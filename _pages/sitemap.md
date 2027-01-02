---
layout: archive
title: "Sitemap · 网站地图"
permalink: /sitemap/
author_profile: true
---

<div id="site-directory">
<h2>Pages · 主要页面</h2>
<ul>
<li><a href="/">Home</a> · <a href="/zh/">中文主页</a></li>
<li><a href="/#timeline">Timeline</a> · <a href="/zh/#timeline">求学与工作经历</a></li>
{% for link in site.data.navigation.main %}
<li><a href="{{ link.url }}">{{ link.title }}</a> · <a href="{{ site.data.languages[link.url] }}">{{ site.data.zh.nav[link.title] }}</a></li>
{% endfor %}
<li><a href="/talkmap.html">Talk map</a> · <a href="/zh/talkmap.html">报告地图</a> · <a href="/talkmap/map.html">Full map / 全屏地图</a></li>
<li><a href="/terms/">Terms and Privacy Policy · 条款与隐私政策</a></li>
</ul>
{% for link in site.data.navigation.main %}
{% assign key = link.url | remove: '/' %}
{% assign items = site.collections | where: 'label', key | first %}
{% if items.docs.size > 0 %}
<h2>{{ link.title }} · {{ site.data.zh.nav[link.title] }} ({{ items.docs.size }})</h2>
<ul>
{% for item in items.docs reversed %}
<li><a href="{{ item.url }}">{{ item.title | escape }}</a></li>
{% endfor %}
</ul>
{% endif %}
{% if key == 'patents' %}
{% assign cn = site.pages | sort: "url" %}
<h2>Chinese patents · 中国专利</h2>
{% for kind in (1..2) %}
<h3>{% if kind == 1 %}Granted · 已授权{% else %}Published applications · 申请公布{% endif %}</h3>
<ul lang="zh-CN">
{% for p in cn reversed %}
{% unless p.url contains "/patents/CN" %}{% continue %}{% endunless %}
{% assign number = p.url | split: '/' | last %}
{% assign suffix = number | slice: -1 %}
{% if kind == 1 %}{% assign wanted = 'B' %}{% else %}{% assign wanted = 'A' %}{% endif %}
{% if suffix == wanted %}
<li><a href="{{ p.url }}">{{ p.title | escape }}</a> · {{ number }}</li>
{% endif %}
{% endfor %}
</ul>
{% endfor %}
{% endif %}
{% endfor %}
</div>
