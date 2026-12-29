---
layout: archive
title: "孙军渭 · 个人简历"
lang: zh-CN
permalink: /zh/cv/
author_profile: true
---

{% include download-cv.html %}

## 教育背景

- **人机交互博士**，西蒙菲莎大学交互艺术与技术学院，2019 年。导师 Wolfgang Stuerzlinger。[博士论文](/publications/2019-09-23-SFUThesis)
- **计算机科学硕士**，西安大略大学，2012 年。导师 Olga Veksler。[硕士论文](/publications/2012-12-21-UWOThesis)
- **智能科学与技术学士**，北京大学，2011 年。

## 工作与科研经历

{% for step in site.data.career limit:6 %}
<div class="list__item"><strong>{{ step.place_zh }}</strong> · {{ step.period | replace: 'present', '至今' }}<p>{{ step.role_zh }} <a href="{{ step.url }}">查看详情</a></p></div>
{% endfor %}

## 荣誉与奖励

- 2024 年，华为 HarmonyOS 创新大赛一等奖
- 2022 年，华为协作奖
- 2021 年，华为跨团队支持奖、攻坚奖
- 2019 年、2017 年，西蒙菲莎大学研究生奖学金
- 2019 年、2018 年、2016 年，西蒙菲莎大学交互艺术与技术学院差旅及小额科研资助
- 2016 年，[ACM SUI 最佳展示奖](https://sigmr.vrsj.org/SUI2016/award.html)
- 2010 年，北京大学数学建模与计算机应用竞赛三等奖
- 2009 年，北京大学程序设计竞赛三等奖
- 2007 年，中国数学奥林匹克铜牌

## 学术服务

**技术程序委员会委员**　[ICXR 2025](https://icxr.net/2025/index.html)

**会议审稿**　CHI、UIST、IEEE VR、CSCW、DIS、ISMAR、VRST、SUI、Graphics Interface、Creativity & Cognition。[分年度记录](/cv/#academic-service)

## 教学与学术成果

[教学经历](/zh/teaching/) · [论文及学位论文](/zh/publications/) · [专利](/zh/patents/) · [学术报告](/zh/talks/)
