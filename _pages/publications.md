---
layout: archive
title: "Publications"
permalink: /publications/
author_profile: true
---

[Google Scholar](https://scholar.google.ca/citations?user=q0qhWsAAAAAJ&hl=en) · [DBLP](https://dblp.org/pid/85/3281-1.html)

<details>
<summary>How to read the indexing information</summary>
<p>DBLP links to individual publications. EI Compendex labels identify a journal, conference proceedings or book series in <a href="https://assets.ctfassets.net/o78em1y1w4i4/1vOKA5ELqWIoXeukEI0KPk/25a74b602fc5149a096bd87bf7d9c5e1/COMPENDEX_Source-list-082026.xlsx">Elsevier’s August 2026 source list (Excel)</a>. ESCI identifies a journal in the Emerging Sources Citation Index. These source listings do not confirm individual article coverage. An omitted label means coverage has not been verified.</p>
</details>

{% include base_path %}

{% include paper-tools.html %}

{% for post in site.publications reversed %}
  {% include archive-single.html %}
{% endfor %}
