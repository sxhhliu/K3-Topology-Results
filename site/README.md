# Website · 数学研究主页

Open the [English homepage](https://sxhhliu.github.io/K3-Topology-Results/) or [中文主页](https://sxhhliu.github.io/K3-Topology-Results/zh/). To rebuild locally, use Python 3.10 or later and Git. From a full checkout of `main` with unchanged file bytes, run the following commands.

```sh
python records/check.py
python site/build.py ../K3-preview
```

The first command checks the saved Git records. The second writes 64 HTML pages, 30 PDF files, a sitemap, graphics, styles and scripts in a separate directory. Open `index.html` there. Links use the production URL. In a test browser, map the production origin to the local output with the project path `/K3-Topology-Results/` preserved.

从主分支仓库根目录运行以上命令。需完整 Git 历史及与入库时字节一致的文件。Windows 如有换行转换，可在另一空目录使用 `git -c core.autocrlf=false clone https://github.com/sxhhliu/K3-Topology-Results.git` 检出原字节。第一步核验存证，第二步把 64 个内容页、30 份 PDF、站点地图和静态资源写入独立目录。入口为 `index.html`，链接指向正式站点。离线测试可在隔离浏览器中把站点域名映射到本地预览，并保留项目路径。

## Data and maintenance · 数据和维护

* [manifest.json](../records/manifest.json) supplies the titles, K3 numbers, bilingual summaries, order and version evidence. The builder reads the English abstracts directly from the registered TeX files and checks every PDF and TeX hash. An unexpected hash stops the build. Keep older snapshots intact when recording a new version.
* [版本清单](../records/manifest.json)提供题名、题号、双语概述、排名与时间证据。英文原摘要取自 TeX。若源文件或 PDF 的校验值变化，构建会中止。新增版本时保留原存证，先补新版本及平台时间，再更新校验项。
* The current MathML is cached in `mathml.json`. To add expressions, make Node.js and KaTeX 0.19.4 available to `compile-math.cjs` and rebuild. No JavaScript library is downloaded by visitors. Run `python site/draw.py` only to redraw the trefoil graphics.
* 已有公式直接复用 MathML 缓存。新增公式时，配置 Node.js 与 KaTeX 0.19.4 供 `compile-math.cjs` 调用。访客无需下载额外的数学渲染库。`python site/draw.py` 用来重新绘制三叶结图案。
* GitHub Pages serves the root of `gh-pages`. It contains only the static output. After checking a build, publish that exact output to the existing branch with a normal fast-forward push. Changes to `main` alone leave the published copy unchanged.
* 站点从 `gh-pages` 分支根目录发布。该分支仅存静态成品，核对完毕后以普通快进推送更新。只更新 `main` 不会自动改变网站。
