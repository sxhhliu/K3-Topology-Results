"""Verify recorded Git snapshots without network access. Run python records/check.py."""
import hashlib
import json
import subprocess
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent


def git(*args, data=None):
    return subprocess.run(["git", *args], cwd=ROOT, input=data,
                          capture_output=True, check=True).stdout


def require(value, label):
    if not value:
        raise ValueError(f"Mismatch: {label}")


def check():
    register = json.loads((HERE / "manifest.json").read_text("utf-8"))
    log = json.loads((HERE / "github-activity.json").read_text("utf-8"))
    snapshot = register["source_snapshot"]
    require(log["through_commit"] == snapshot, "snapshot")
    activity = log["activity"]
    require(activity[-1]["after"] == snapshot, "last activity")
    commits = git("rev-list", "--reverse", "--first-parent", snapshot).decode().splitlines()
    dates, trees = {}, {}
    for commit in commits:
        dates[commit] = git("show", "-s", "--format=%aI%n%cI", commit).decode().splitlines()
        listing = git("ls-tree", "-r", "--format=%(objectname)%x09%(path)", commit)
        trees[commit] = {p: b for line in listing.decode().splitlines()
                         for b, p in [line.split("\t", 1)]
                         if p.count("/") == 1 and p.endswith((".tex", ".pdf"))}
    position = 0
    first = {}
    before = "0" * 40
    for event in activity:
        require(event["ref"] == "refs/heads/main" and event["before"] == before, "event chain")
        before = event["after"]
        end = commits.index(before) + 1
        require(end > position, "monotone history")
        for commit in commits[position:end]:
            first[commit] = event
        position = end

    ids = sorted({oid for tree in trees.values() for oid in tree.values()})
    batch = git("cat-file", "--batch", data=("\n".join(ids) + "\n").encode())
    off, files = 0, {}
    for expected in ids:
        end = batch.index(b"\n", off)
        oid, kind, size = batch[off:end].decode().split()
        require(oid == expected and kind == "blob", expected)
        off = end + 1
        files[oid] = batch[off:off+int(size)]
        off += int(size) + 1
    sums = {}
    count = 0
    papers = register["papers"]
    require(len(papers) == len({p["slug"] for p in papers}) == 33, "complete index")
    for p in papers:
        stem = p["problem"] + "/" + p["slug"]
        paths = [stem + ".pdf", stem + ".tex"]
        sequence, previous = [], None
        for c in commits:
            pair = tuple(trees[c].get(f) for f in paths)
            if any(pair) and pair != previous:
                require(all(pair), stem)
                sequence.append(c)
            previous = pair
        require(sequence == [v["commit"] for v in p["github_versions"]], stem)
        for v in p["github_versions"]:
            count += 1
            c = v["commit"]
            ev = first[c]
            require(dates[c] == [v["git_author_time"], v["git_commit_time"]], c)
            require((ev["id"], ev["timestamp"], ev["after"]) ==
                    (v["main_activity_id"], v["main_time_utc"], v["main_head"]), c)
            for path in paths:
                meta = v["files"][path[-3:]]
                oid = trees[c][path]
                require(meta["path"] == path and meta["blob"] == oid, path)
                require(trees[ev["after"]][path] == oid, "pushed bytes " + path)
                b = files[oid]
                require(meta["bytes"] == len(b), path)
                sums[path] = hashlib.sha256(b).hexdigest()
                require(sums[path] == meta["sha256"], path)
        for path in paths:
            require(sums[path] == hashlib.sha256((ROOT / path).read_bytes()).hexdigest(), path)
    require(set(sums) == set(trees[snapshot]), "baseline paths")
    text = "".join(f"{sums[f]}  {f}\n" for f in sorted(sums))
    require(text == (HERE / "SHA256SUMS").read_text("utf-8"), "SHA256SUMS")
    print(f"OK: {len(papers)} papers, {count} historical file pairs, "
          f"{len(sums)} baseline files. Network records are not re-fetched.")


if __name__ == "__main__":
    check()
