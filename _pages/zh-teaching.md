---
layout: archive
title: "教学经历"
permalink: /zh/teaching/
lang: zh-CN
author_profile: true
---

{% for course in site.teaching reversed %}
<div class="list__item">
<h2 class="archive__item-title"><a href="{{ course.url }}">{{ course.title }}</a></h2>
<p>{{ course.period }} · {{ course.venue }}</p>
<p>{{ site.data.summary_zh[course.url] }}</p>
{% if course.assistant_courses %}{% include assistant-courses.html courses=course.assistant_courses %}{% endif %}
</div>
{% endfor %}
