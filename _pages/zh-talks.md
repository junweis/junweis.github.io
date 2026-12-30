---
layout: archive
title: "学术报告"
permalink: /zh/talks/
lang: zh-CN
author_profile: true
---

[查看报告地图](/zh/talkmap.html)

{% for talk in site.talks reversed %}
<div class="list__item">
<h2 class="archive__item-title"><a href="{{ talk.url }}">{{ talk.title }}</a></h2>
<p>{{ talk.date | date: "%Y年%m月%d日" }} · {% case talk.type %}{% when "Research Talk" %}研究报告{% when "Invited Talk" %}受邀报告{% else %}会议报告{% endcase %}</p>
<p>{{ talk.venue }} · {{ talk.location }}</p>
<p class="archive__item-excerpt">{{ site.data.summary_zh[talk.url] }}</p>
</div>
{% endfor %}
