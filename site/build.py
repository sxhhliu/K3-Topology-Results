"""Build a bilingual static site from the dated manuscript register. Python 3.10+."""
from pathlib import Path
import datetime as dt
import hashlib
from html import escape
import json
import re
import subprocess
import sys

SRC = Path(__file__).resolve().parent
REPO = SRC.parent
RECORDS = REPO / 'records'
register = json.loads((RECORDS / 'manifest.json').read_text(encoding='utf-8'))
PAPERS = register['papers']
OWNER, NAME = register['repository'].split('/')
ROOT = f'https://{OWNER}.github.io/{NAME}/'
GH = 'https://github.com/' + register['repository']
EMAIL = '52300155012@stu.ecnu.edu.cn'
AUTHOR = 'Wenbiao Liu'
ORG = 'School of Mathematical Sciences, East China Normal University'
BOOK = 'https://doi.org/10.1090/surv/295'
REG = GH + '/blob/main/records/README.md'
SITE_LINKS = []
WRITTEN = set()
FRAGS = re.compile(r'(\$.*?\$|\\\(.*?\\\)|\\\[.*?\\\])', re.S)
MATH = {}
ABSTRACTS = {}


def collect_math():
    """Pin rendered MathML, with no web font, remote script or JS dependency."""
    path = SRC / 'mathml.json'
    if path.exists():
        MATH.update(json.loads(path.read_text('utf-8')))
    todo = {}
    for p in PAPERS:
        source = (REPO / p['github_versions'][-1]['files']['tex']['path']).read_text('utf-8')
        body = re.search(r'\\begin\{abstract\}(.*?)\\end\{abstract\}', source, re.S)
        if not body:
            raise ValueError('Missing abstract for ' + p['slug'])
        tex = body[1].strip()
        ABSTRACTS[p['slug']] = tex
        for s in (tex, *p['summary'].values()):
            for m in FRAGS.findall(s):
                if m in MATH:
                    continue
                arg = m[1:-1] if m.startswith('$') else m[2:-2]
                todo[m] = [m, arg, m.startswith(r'\[')]
    if todo:
        result = subprocess.run(['node', str(SRC / 'compile-math.cjs')],
                                input=json.dumps(list(todo.values())).encode(),
                                stdout=subprocess.PIPE, check=True)
        MATH.update(json.loads(result.stdout))
        path.write_bytes((json.dumps(MATH, sort_keys=True, indent=2, ensure_ascii=False)+'\n').encode())


def text(s):
    s = s.replace(r'M\"obius', 'Möbius').replace(r'Teichm\"uller', 'Teichmüller')
    s = s.replace(r'\emph{every}', 'every').replace('---', '—').replace('--', '–')
    return ' '.join(s.split())


def math_text(s):
    def prose(t):
        val = escape(text(t), quote=False)
        if '\\' in val or '$' in val:
            raise ValueError('Unparsed TeX: ' + val[:100])
        return val.replace('every', '<em>every</em>', 1) if r'\emph{every}' in t and val.count('every') == 1 else val
    out = []
    for j, part in enumerate(FRAGS.split(s)):
        if j % 2:
            out.append(MATH[part])
        else:
            if part[:1].isspace():
                out.append(' ')
            out.append(prose(part))
            if part.strip() and part[-1:].isspace():
                out.append(' ')
    return ''.join(out).strip()


def save(path, content):
    path = OUT / path
    if path in WRITTEN:
        raise ValueError('Duplicate route: ' + str(path))
    WRITTEN.add(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_bytes(content.encode('utf-8') if isinstance(content, str) else content)


def home(lang):
    return ROOT + ('zh/' if lang == 'zh' else '')


def route(p):
    return 'papers/' + p['slug'] + '/'


def pdf_url(p):
    return ROOT + route(p) + p['slug'] + '.pdf'


def link_file(v, ext):
    return f"{GH}/blob/{v['commit']}/{v['files'][ext]['path']}"


def jsonld(data):
    return json.dumps(data, ensure_ascii=False).replace('<', r'\u003c')


def label_date(iso, lang):
    d = dt.date.fromisoformat(iso[:10])
    if lang == 'zh':
        return f'{d.year} 年 {d.month} 月 {d.day} 日'
    return f"{d.day} {d.strftime('%b')} {d.year}"


def moment(iso):
    return iso[:10] + ' · ' + iso[11:19] + ' UTC'


def files_check():
    for p in PAPERS:
        for ext, f in p['github_versions'][-1]['files'].items():
            data = (REPO / f['path']).read_bytes()
            if hashlib.sha256(data).hexdigest() != f['sha256']:
                raise ValueError(f"Unregistered file version: {f['path']}")
            if ext == 'pdf':
                save(route(p) + p['slug'] + '.pdf', data)


def svg(name):
    paths = {
        'open': '<path d="M6 18 18 6M6 6h12v12"/>',
        'next': '<path d="M4 12h16m-7-7 7 7-7 7"/>',
        'back': '<path d="M20 12H4m7-7-7 7 7 7"/>',
        'down': '<path d="m5 9 7 7 7-7"/>',
        'mail': '<rect x="2.5" y="4.5" width="19" height="15" rx="2"/><path d="m3 6 9 7 9-7"/>',
        'search': '<circle cx="10.5" cy="10.5" r="6.8"/><path d="m16 16 5 5"/>',
        'pdf': '<path d="M5 2.5h9l5 5V21H5zM14 3v5h5M9 12h6m-6 4h4"/>',
        'copy': '<rect x="8" y="8" width="12" height="13" rx="2"/><path d="M15 5V3H4v13h1"/>',
        'check': '<path d="m4 12 5 5L20 6"/>',
        'language': '<circle cx="12" cy="12" r="9.2"/><ellipse cx="12" cy="12" rx="4" ry="9.2"/><path d="M3 12h18"/>'
    }
    return '<svg aria-hidden="true" viewBox="0 0 24 24" class="ico" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">' + paths[name] + '</svg>'


def output(lang, part, title, desc, content, *, data=None, paper=None):
    en = lang == 'en'
    L = lambda a, b: a if en else b
    base = home(lang)
    tag = L('en', 'zh-Hans')
    url = base + part
    alt_url = home(L('zh', 'en')) + part
    css = ROOT + 'assets/style.css'
    extra = ''
    if paper and en:
        v = paper['github_versions'][-1]
        # This is the date of the bylined GitHub file linked here.
        meta = dict(citation_title=paper['title'], citation_author=AUTHOR,
                    citation_author_institution=ORG,
                    citation_publication_date=v['main_time_utc'][:10].replace('-', '/'),
                    citation_pdf_url=pdf_url(paper), citation_abstract_html_url=url,
                    citation_language='en')
        extra = '\n'.join(f'<meta name="{k}" content="{escape(v)}">' for k,v in meta.items())
    entry = f'<script type="application/ld+json">{jsonld(data)}</script>' if data else ''
    title = escape(title)
    desc = escape(desc)
    page = f"""<!doctype html>
<html lang="{tag}">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>{title}</title>
<meta name="description" content="{desc}">
<meta name="author" content="{AUTHOR}">
<meta name="theme-color" content="#f9f8f3">
<meta property="og:type" content="{'article' if paper else 'website'}">
<meta property="og:url" content="{url}">
<meta property="og:title" content="{title}">
<meta property="og:description" content="{desc}">
<link rel="canonical" href="{url}">
<link rel="alternate" hreflang="en" href="{ROOT+part}">
<link rel="alternate" hreflang="zh-Hans" href="{home('zh')+part}">
<link rel="alternate" hreflang="x-default" href="{ROOT+part}">
<link rel="icon" href="{ROOT}assets/knot.svg" type="image/svg+xml">
<link rel="stylesheet" href="{css}">
{extra}
{entry}
<script src="{ROOT}assets/site.js" defer></script>
</head>
<body id="top">
<a class="skip" href="#main">{L('Skip to content','跳至正文')}</a>
<header class="wrap mast">
<a class="brand" href="{base}"><img width="39" height="38" src="{ROOT}assets/knot.svg" alt=""><span>{AUTHOR}</span></a>
<nav aria-label="{L('Main navigation','主导航')}">
<a href="{base}#papers">{L('Papers','论文')}</a>
<a href="{base}versions/" {'aria-current="page"' if part=='versions/' else ''}>{L('Version history','版本记录')}</a>
<a class="external" href="{GH}">GitHub {svg('open')}</a>
<a id="switch" href="{alt_url}" hreflang="{L('zh-Hans','en')}" lang="{L('zh-Hans','en')}">{svg('language')}{L('中文','English')}</a>
</nav>
</header>
<main id="main" class="wrap">
{content}
</main>
<footer class="wrap foot">
<div><strong>{AUTHOR}</strong><span>{L(ORG,'华东师范大学数学科学学院')}</span></div>
<a href="mailto:{EMAIL}">{EMAIL}</a>
<a class="top" href="#top">{L('Back to top','回到页首')} ↑</a>
</footer>
</body></html>
"""
    save(('' if en else 'zh/') + part + 'index.html', page)
    SITE_LINKS.append(url)


def person():
    return {'@type':'Person', 'name':AUTHOR, 'url':ROOT,
            'affiliation':{'@type':'Organization','name':ORG}}


def notice(lang):
    if lang == 'zh':
        h = '核验与署名'
        b = '这些研究稿尚待人工完整核验。若使用文中的思想、构造或论证，请注明篇名、Wenbiao Liu 和所用版本，并标明待核状态。请在核定版公布后再将结论作为已证定理引用。'
        a = '了解核查范围'
    else:
        h = 'Verification and credit'
        b = 'Full human verification is pending. If you build on an idea or argument, please credit Wenbiao Liu, name the paper and link the exact version. Flag claims awaiting verification and wait for a verified version before relying on them as theorems.'
        a = 'Review status'
    return f'<aside class="notice"><h2>{h}</h2><p>{b} <a href="{GH}#guide">{a} {svg("open")}</a></p></aside>'

def topic_label(p,lang):
    return re.sub(r'(?: and K3 |与 )\d+\.\d+$', '', p['topic'][lang])


def landing(lang):
    en = lang == 'en'
    L = lambda a, b: a if en else b
    base = home(lang)
    groups = list({p['topic']['en']:topic_label(p,lang) for p in PAPERS}.items())
    options = ''.join(f'<option value="{j}">{escape(name)}</option>' for j,(_,name) in enumerate(groups))
    rows, items = [], []
    for p in PAPERS:
        slug, title, n, pr = p['slug'],p['title'],p['rank'],p['problem']
        link = base + route(p)
        group = [k for k,name in groups].index(p['topic']['en'])
        hx = p['hexagon']
        places = f'<a class="hex" href="{hx["version_url"]}">HexagonMath {svg("open")}</a>' if hx else ''
        terms = ' '.join([f"{n:02} {n} K3 {pr}", title, *p['topic'].values(),
                          *(text(s) for s in p['summary'].values()), slug, hx['id'] if hx else ''])
        info = f"{p['pages']} "+L('pp.', '页')
        rows.append(f"""<li id="{slug}" class="row" data-text="{escape(terms)}" data-topic="{group}" data-hex="{int(bool(hx))}">
<span class="num">{n:02}</span>
<div class="entry">
<div class="tagline"><span class="knum">K3 {pr}</span><span class="dot">·</span><span>{topic_label(p,lang)}</span></div>
<h3 lang="en"><a href="{link}">{escape(title)}</a></h3>
<div class="row-links"><a href="{link}">{L('Abstract','摘要')}</a><a href="{GH}/blob/main/{p['review']}#map-{lang}">{L('Proof review','审查报告')}</a>{places}</div>
</div>
<div class="read"><a class="pdf" title="{escape(title)}" aria-label="{L('PDF for ','下载 PDF ')}{escape(title)}" href="{pdf_url(p)}">{svg('pdf')}PDF</a><span>{info}</span></div>
</li>""")
        items.append({'@type':'ListItem','position':n,'name':title,'url':link})
    intro = L('I study low-dimensional topology, with a focus on knots, three-manifolds and mapping class groups. This collection follows questions from the K3 problem list.',
              '我的研究方向是低维拓扑，主要关注纽结、三维流形与映射类群。这里收录我围绕 K3 低维拓扑问题集撰写的研究稿。')
    paper_title = L('Research manuscripts','研究论文')
    about = L('Papers are ranked by the scope, difficulty and sharpness of their claims. Full human verification is pending.',
              '按项目内部的数学价值评估排列，综合考虑结论范围、难度和锐性。所有稿件尚待人工完整核验。')
    options_html = f"""<div class="filters" hidden>
<label class="find">{svg('search')}<input type="search" id="q" placeholder="{L('Search titles, topics or K3 numbers','检索题名、主题或 K3 题号')}" aria-label="{L('Search papers','搜索论文')}"></label>
<label class="select"><select id="topic" aria-label="{L('Topic','研究主题')}"><option value="">{L('All topics','所有主题')}</option>{options}</select>{svg('down')}</label>
<label class="toggle"><input type="checkbox" id="hexonly"><span>HexagonMath</span></label>
</div>"""
    html = f"""
<section class="hero">
<div class="bio">
<p class="eyebrow">{L('Low-dimensional topology','低维拓扑')}</p>
<h1>{AUTHOR}</h1>
<p class="affil">{L('School of Mathematical Sciences<br>East China Normal University','华东师范大学数学科学学院')}</p>
<p class="bio-text">{intro}</p>
<div class="contacts"><a class="mail" href="mailto:{EMAIL}">{svg('mail')}{EMAIL}</a>
<a href="#contact">{L('Collaboration','合作交流')}{svg('next')}</a></div>
</div>
<figure><img src="{ROOT}assets/trefoil.svg" alt="{L('Three-lobed projection of a trefoil knot with alternating crossings','三叶结的交替投影')}" fetchpriority="high" width="460" height="390">
<figcaption><i>T</i>(2, 3)&ensp; · &ensp;{L('Trefoil knot','三叶结')}</figcaption></figure>
</section>
<section id="papers" aria-labelledby="catalogue">
<div class="title-line"><h2 id="catalogue">{paper_title}</h2>
<span class="count" aria-live="polite" id="count" data-size="{len(PAPERS)}">{L('33 papers · 24 problems','33 篇论文 · 24 个题号')}</span></div>
<p class="blurb">{about} <a href="#credit">{L('How to credit this work','如何注明来源')}</a></p>
{options_html}
<ol id="results">{''.join(rows)}</ol>
<div id="empty" hidden><h3>{L('No matching papers','未找到匹配的论文')}</h3><button type="button" id="reset">{L('Clear filters','清除筛选')}</button></div>
</section>
<section id="credit">{notice(lang)}</section>
<section class="end-grid" id="contact">
<div><h2>{L('Work with me','合作核读')}</h2>
<p>{L('I welcome questions, corrections, earlier references and independent checks, even for a single lemma. Please include the title, version and theorem or line number in your email.',
      '欢迎合作研究、提供先行文献或一起核对一条引理。来信时请注明篇名、版本、定理编号或源码行号。')}</p>
<a class="mail" href="mailto:{EMAIL}">{svg('mail')}{EMAIL}</a></div>
<div><h2>{L('The K3 collection','关于 K3 问题集')}</h2>
<p>{L('Problem numbers refer to', '题号取自')} <a href="{BOOK}"><i>K3: A New Problem List in Low-Dimensional Topology</i></a>{L(', edited by R. İnanç Baykur, Robion C. Kirby and Daniel Ruberman.', '，由 R. İnanç Baykur、Robion C. Kirby 和 Daniel Ruberman 编著。')}</p>
<a class="inline" href="{base}versions/">{L('Browse version records','查看版本存证')}{svg('next')}</a></div></section>"""
    output(lang, '', L('Wenbiao Liu · Low-dimensional topology | East China Normal University',
                        'Wenbiao Liu · 低维拓扑研究 | 华东师范大学数学科学学院'),
           L('Research by Wenbiao Liu at East China Normal University. Explore 33 manuscripts on 24 K3 problems in low-dimensional topology, with abstracts, proofs and version records.',
             '华东师范大学数学科学学院 Wenbiao Liu 的低维拓扑研究主页。按 K3 题号、研究主题查找 33 篇研究稿的摘要、论文、双语证明审查与公开版本记录。'),
           html, data={'@context':'https://schema.org','@type':'CollectionPage','name':AUTHOR+' · '+paper_title,
                       'author':person(), 'url':base,'mainEntity':{'@type':'ItemList','itemListElement':items}})


def checksum(name, digest):
    return f'<div class="hash"><span>{name}</span><code>{digest}</code></div>'


def timeline(p, lang):
    L = lambda a,b: a if lang=='en' else b
    bits = []
    hx = p['hexagon']
    if hx:
        bits.append(f"""<li><time datetime="{hx['version_date']}">{hx['version_date']}</time>
<h3><a href="{hx['version_url']}">HexagonMath · {hx['id']} {svg('open')}</a></h3>
<p><a href="{hx['pdf_url']}">{L('Platform PDF','平台 PDF')}</a> · {L('Date as listed on HexagonMath','日期取自平台版本页')}</p>
<details><summary>SHA-256</summary>{checksum('PDF',hx['pdf_sha256'])}</details></li>""")
    for j,v in enumerate(p['github_versions']):
        c = v['commit']
        label = L('GitHub manuscript with author and affiliation','GitHub 署名版') if j or hx else L('First GitHub manuscript','GitHub 首次入库版')
        cg = dt.datetime.fromisoformat(v['git_commit_time']).astimezone(dt.timezone.utc).isoformat()
        more = ''
        if v['main_head'] != c:
            more = f""" · <a href="{GH}/tree/{v['main_head']}">{L('Pushed head','推送时分支头')} {v['main_head'][:8]}</a>"""
        bits.append(f"""<li><time datetime="{v['main_time_utc']}">{moment(v['main_time_utc'])}</time>
<h3>{label}</h3>
<p><a href="{link_file(v,'pdf')}">PDF</a> · <a href="{link_file(v,'tex')}">TeX</a> · <a href="{GH}/commit/{c}">{L('Commit','提交')} {c[:8]}</a>{more}</p>
<details><summary>{L('SHA-256 and timing','SHA-256 与时间依据')}</summary>
<p>Git · {moment(cg)}<br><a href="{GH}/blob/main/records/github-activity.json">GitHub {L('activity','活动记录')} {v['main_activity_id']}</a></p>
{checksum('PDF',v['files']['pdf']['sha256'])}{checksum('TeX',v['files']['tex']['sha256'])}
</details></li>""")
    return '<ol class="history">' + ''.join(bits) + '</ol>'


def paper_page(p, lang):
    L = lambda a,b: a if lang=='en' else b
    n,pr,title,slug = p['rank'],p['problem'],p['title'],p['slug']
    v = p['github_versions'][-1]
    hx = p['hexagon']
    home_url = home(lang)
    pf = f"{GH}/blob/main/{p['review']}"
    abstract = math_text(ABSTRACTS[slug])
    summary = math_text(p['summary'][lang])
    date = label_date(v['main_time_utc'],lang)
    ext = f"""<a href="{hx['version_url']}">HexagonMath · {hx['id']} {svg('open')}</a>""" if hx else ''
    more = ''
    if n in (11,12):
        area = 'fillings' if n==11 else 'seifert'
        more = f"""<a href="{GH}/blob/main/3.62/lean/README.md#{area}">{L('Partial Lean checks','部分 Lean 核验')}{svg('open')}</a>"""
    canonical = home_url + route(p)
    same = [q for q in PAPERS if q['problem']==pr and q!=p]
    heading = L('Same problem','同一题号的其他文章') if same else L('Related manuscripts','同主题论文')
    related = same or [q for q in PAPERS if q['topic']==p['topic'] and p!=q][:3]
    also = ''.join(f'<a lang="en" href="{home_url+route(q)}"><small>K3 {q["problem"]}</small>{escape(q["title"])}</a>' for q in related)
    content = f"""
<article class="paper">
<a class="back" href="{home_url}#{slug}">{svg('back')}{L('All manuscripts','全部论文')}</a>
<header class="paper-head">
<p class="eyebrow">K3 {pr} <span>·</span> {topic_label(p,lang)}</p>
<h1 lang="en">{escape(title)}</h1>
<p class="by">{AUTHOR} <span>·</span> {L(ORG,'华东师范大学数学科学学院')}</p>
<div class="tools"><a class="primary" href="{pdf_url(p)}">{svg('pdf')}{L('Read PDF','阅读全文')} · {p['pages']} {L('pp.', '页')}</a>
<a href="{link_file(v,'tex')}">{L('LaTeX source','LaTeX 源码')}{svg('open')}</a>{ext}</div>
</header>
<div class="columns"><div class="reading">
<h2>{L('Summary','中文概要')}</h2><p class="lead">{summary}</p>
<h2>{L('Abstract','英文原摘要')}</h2><div lang="en" class="abstract">{abstract}</div>
<p class="note">{L('The abstract above is from the manuscript. Its mathematical claims await full human verification.',
                  '以上英文摘要取自论文原文。文中数学主张仍待人工完整核验。')}</p>
</div>
<aside class="side">
<div class="side-card">
<h2>{L('Reading guide','核读入口')}</h2>
<span>{L('GitHub version','GitHub 署名版本')} · {date}<br>{L('Draft awaiting human verification','研究稿，尚待人工完整核验')}</span>
<a href="{pf}#map-{lang}">{L('Theorems and proof lines','定理及证明行号')}{svg('open')}</a>
<a href="{pf}#audit-{lang}">{L('Review and source checks','复审与文献核查')}{svg('open')}</a>
{more}<a href="#versions">{L('Version history','版本记录')}{svg('down')}</a>
<a href="mailto:{EMAIL}?subject=K3%20{pr}%20%7C%20{slug}">{L('Discuss this paper','联系讨论')}{svg('mail')}</a>
</div>
<div class="related"><h2>{heading}</h2>{also}</div>
</aside></div>
{notice(lang)}
<section class="version-section" id="versions">
<h2>{L('Version history','版本记录')}</h2>
<p class="blurb">{L('GitHub times mark when each version first reached the main branch. Expand an entry for its Git commit time and file checksums.',
'GitHub 时间对应各版本首次进入主分支的活动记录。展开可查看 Git 提交时间和文件校验值。')}
<a href="{REG}#{slug}">{L('View register','查看存证表')} {svg('open')}</a></p>
{timeline(p,lang)}
<button class="copy" type="button" data-copy="{canonical}" hidden>{svg('copy')}<span>{L('Copy page link','复制本页链接')}</span></button>
<a class="inline" href="{home_url}versions/">{L('All versions','全部版本记录')}{svg('next')}</a>
</section>
</article>"""
    meta={'@context':'https://schema.org','@type':'ScholarlyArticle','headline':title,'name':title,
          'author':person(),'url':canonical,'inLanguage':'en','datePublished':v['main_time_utc'][:10],
          'description':text(p['summary'][lang]),'keywords':['K3 '+pr,p['topic']['en'],'low-dimensional topology'],
          'encoding':{'@type':'MediaObject','contentUrl':pdf_url(p),'encodingFormat':'application/pdf','sha256':v['files']['pdf']['sha256']},
          'version':v['commit'],'creativeWorkStatus':'Research draft'}
    if hx:
        meta['isBasedOn'] = hx['version_url']
    output(lang,route(p),title+' · Wenbiao Liu | K3 '+pr+L('',' · 中文概要'),
           'Wenbiao Liu · K3 '+pr+'. '+text(p['summary'][lang]),content,data=meta,paper=p)

def versions(lang):
    L = lambda a,b: a if lang=='en' else b
    home_url=home(lang)
    name = L('Version history','版本记录')
    rows=[]
    for p in sorted(PAPERS, key=lambda x:((x['hexagon'] or {}).get('version_date',x['github_versions'][0]['main_time_utc'][:10]),x['rank'])):
        hg,first = p['hexagon'],p['github_versions'][0]
        hx=(f'<a href="{hg["version_url"]}">HexagonMath · {hg["id"]} {svg("open")}</a>' if hg else
            f'<a href="{link_file(first,"pdf")}">{L("First GitHub PDF","GitHub 首版 PDF")} {svg("open")}</a>')
        date = hg['version_date'] if hg else first['main_time_utc'][:10]
        rows.append(f"""<li class="vrow"><time datetime="{date}">{date}</time><div>
        <h3 lang="en"><a href="{home_url+route(p)}#versions">{escape(p['title'])}</a></h3>
        <p>K3 {p['problem']} <span>·</span> {hx}</p></div>
        <a class="inline" href="{home_url+route(p)}#versions">SHA-256 {svg('next')}</a></li>""")
    overview = ''
    for v,a,b in [(PAPERS[5]['github_versions'][0],'First 24 manuscripts','首批 24 篇进入主分支'),
                  (PAPERS[5]['github_versions'][1],'Bylines and affiliations added','首批 24 篇增加署名和单位'),
                  (PAPERS[2]['github_versions'][0],'Six earlier preprints added','六篇较早的预印本入库'),
                  (PAPERS[0]['github_versions'][0],'Three additional manuscripts','另三篇研究稿入库')]:
        overview+=f"""<li><time datetime="{v['main_time_utc']}">{moment(v['main_time_utc'])}</time>
        <h3>{L(a,b)}</h3><a class="inline" href="{GH}/tree/{v['main_head']}">{L('Snapshot','版本快照')} · {v['main_head'][:8]} {svg('open')}</a></li>"""
    desc = L('Earliest versions documented here for 33 papers by Wenbiao Liu. Compare dated GitHub files with six earlier HexagonMath deposits.',
             'Wenbiao Liu 的 33 篇研究稿，按本表可核对的最早版本日期排列。六篇有更早的 HexagonMath 预印本。')
    html=f"""<div class="archive">
<a class="back" href="{home_url}#papers">{svg('back')}{L('All manuscripts','全部论文')}</a>
<p class="eyebrow">K3 · {L('Research archive','论文档案')}</p>
<h1>{name}</h1><p class="blurb">{desc}</p>
<ol class="moments">{overview}</ol>
<p>{L('GitHub times come from repository activity in UTC. HexagonMath dates use the calendar day on the v1 record. Compare SHA-256 values to check which file you have. The records alone cannot determine mathematical priority or correctness.',
'GitHub 时间来自仓库活动记录，采用 UTC。HexagonMath 日期取自 v1 版本页，精确到日。校验值用于核对文件内容。仅凭这些记录无法判定数学优先权或结论是否正确。')}</p>
<p class="registry"><a href="{REG}">{L('View register','逐篇存证表')} {svg('open')}</a>
<a href="{GH}/blob/main/records/manifest.json">{L('Manifest · JSON','完整清单 · JSON')} {svg('open')}</a>
<a href="{GH}/blob/main/records/SHA256SUMS">{L('Checksums','当前文件校验值')} {svg('open')}</a></p>
<h2>{L('By earliest recorded version','按可核对的最早版本排列')}</h2>
<ol class="version-list">{''.join(rows)}</ol></div>"""
    output(lang,'versions/',name+' · '+AUTHOR,desc,html)


def build():
    collect_math()
    files_check()
    for a in ('knot.svg','trefoil.svg','site.js','style.css'):
        save('assets/'+a,(SRC/a).read_bytes())
    for lang in ('en','zh'):
        landing(lang)
        versions(lang)
        for p in PAPERS:
            paper_page(p,lang)
    save('.nojekyll','')
    save('sitemap.xml','<?xml version="1.0" encoding="UTF-8"?>\n'
         '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n' +
         ''.join(f'  <url><loc>{escape(link)}</loc></url>\n' for link in SITE_LINKS) + '</urlset>\n')
    save('404.html',f"""<!doctype html><html lang="en"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1"><meta name="robots" content="noindex">
<title>Page not found · Wenbiao Liu</title><link rel="stylesheet" href="{ROOT}assets/style.css"></head>
<body><main class="wrap paper"><p class="eyebrow">404 · Page not found</p><h1>Wenbiao Liu</h1>
<p><a href="{ROOT}">Research manuscripts</a> · <a href="{ROOT}zh/" lang="zh">中文论文目录</a></p></main></body></html>""")
    print(f"Built {len(SITE_LINKS)} HTML pages and {len(PAPERS)} checked PDFs in {OUT}")


if __name__ == '__main__':
    if len(sys.argv) != 2:
        sys.exit('Usage: python site/build.py PATH_TO_OUTPUT')
    OUT = Path(sys.argv[1]).resolve()
    if OUT == REPO or OUT in REPO.parents or REPO in OUT.parents:
        sys.exit('Choose a separate directory outside the main checkout.')
    if OUT.exists() and any(OUT.iterdir()) and not (OUT / '.nojekyll').exists():
        if {f.name for f in OUT.iterdir()} != {'.git'}:
            sys.exit('Choose an empty folder, an empty worktree or the existing static build.')
    build()
