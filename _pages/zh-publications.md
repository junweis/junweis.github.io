---
layout: archive
title: "论文与学位论文"
permalink: /zh/publications/
lang: zh-CN
author_profile: true
---

[谷歌学术](https://scholar.google.ca/citations?user=q0qhWsAAAAAJ&hl=en) · [DBLP](https://dblp.org/pid/85/3281-1.html)

标题保留英文原文，点击标题查看英文详情。

<details>
<summary>如何理解检索标记</summary>
<p>DBLP 链接指向单篇论文。EI Compendex 表示期刊、会议论文集或丛书列入了 <a href="https://assets.ctfassets.net/o78em1y1w4i4/1vOKA5ELqWIoXeukEI0KPk/25a74b602fc5149a096bd87bf7d9c5e1/COMPENDEX_Source-list-082026.xlsx">Elsevier 2026 年 8 月来源清单（Excel）</a>。ESCI 表示期刊被新兴来源引文索引收录。来源收录不代表单篇论文已被检索，未标注表示尚未核实。</p>
</details>

{% include paper-tools-zh.html %}
{% for post in site.publications reversed %}
{% include archive-single.html %}
{% endfor %}
