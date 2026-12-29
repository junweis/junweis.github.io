---
layout: single
title: "孙军渭 Junwei Sun"
permalink: /zh/
lang: zh-CN
author_profile: true
share: false
description: "孙军渭，宁波数字孪生（东方理工）研究院副研究员，研究三维场景生成与编辑中的人机交互、城市数字孪生、虚拟现实和可穿戴设备。"
---

<div class="profile-kicker">人机交互 · <a href="/" lang="en">English</a></div>

我是孙军渭，现任[宁波数字孪生（东方理工）研究院](https://idt.eitech.edu.cn/)副研究员。我的研究关注人如何与智能系统交互，尤其是如何引导生成式模型创建和编辑三维场景。

{% include stats.html %}
<div class="research-totals">
<a href="/zh/publications/"><strong>{{ site.publications.size | minus: theses }}</strong>学术论文</a>
<a href="/zh/patents/"><strong>{{ grants | plus: china_grants }}</strong>中美授权专利</a>
<a href="/zh/talks/"><strong>{{ site.talks.size }}</strong>学术报告</a>
<a href="/zh/teaching/"><strong>{{ courses }}</strong>主讲课程</a>
</div>

## 研究方向

**三维场景生成与编辑**　如果把餐桌移到窗边，椅子要不要跟着移动？房间里哪些物体应当保持原样？在市重点实验室项目中，我研究如何让用户在生成和修改三维场景时，准确表达这些空间关系和约束。

**数字孪生与可穿戴感知**　我研究城市数字孪生的可信性，也与产业伙伴合作，利用工人佩戴的设备采集第一视角视频，识别装配过程中的工具、零件和操作动作。

**虚拟现实与交互技术**　我研究如何在虚拟环境中[精确摆放物体](/publications/2019-11-12-SlideVR)，如何通过[笔杆操作触摸屏](/publications/2021-05-27-PenShaft)，以及教练如何帮助初学者在[虚拟现实中练习乒乓球](/publications/2026-11-03-HumanCoach)。

[研究项目](/zh/research/) · [论文与学位论文](/zh/publications/) · [专利检索](/zh/patents/)

## 近期动态

<ul class="academic-log">
{% for item in site.data.news limit:5 %}
<li><span>{{ item.date | date: "%Y年%m月" }}</span><a href="{{ item.url }}">{{ item.zh | default: item.text }}</a></li>
{% endfor %}
</ul>

## 产业与教学

在华为多伦多人机交互实验室工作期间，我带领五人团队完成了[灵犀指向遥控器](/patents/2024-09-19-Devices)从原型到量产的研发，也指导了两名硕士实习生，研究三维操作与笔式交互。

我曾在多伦多大学主讲[人机传播](/teaching/2025-uoft-cct202)，在西蒙菲莎大学主讲[艺术与设计中的多媒体编程](/teaching/2017-sfu-instructor)，通过现场编程和游戏项目帮助设计专业学生学习 Java。

## 主要荣誉

- 2024 年，华为 HarmonyOS 创新大赛一等奖
- 2019 年、2017 年，西蒙菲莎大学研究生奖学金
- 2016 年，[ACM SUI 最佳展示奖](https://sigmr.vrsj.org/SUI2016/award.html)，获奖作品为 SHIFT-Sliding and DEPTH-POP for 3D Positioning

<section class="career" id="timeline" aria-labelledby="career-title">
<h2 id="career-title">求学与工作经历</h2>
{% for step in site.data.career %}
<details>
<summary><span>{{ step.period | replace: 'present', '至今' }}</span><strong>{{ step.place_zh | default: step.place }}</strong></summary>
<p>{{ step.role_zh | default: step.role }} <a href="{{ step.url }}">查看详情</a></p>
</details>
{% endfor %}
</section>

## 个人背景

我出生于天津，本科就读于[北京大学](https://www.pku.edu.cn/)智能科学与技术专业，随后在[加拿大西安大略大学计算机科学系](https://www.csd.uwo.ca/)研究医学图像分类，获得硕士学位。我在[西蒙菲莎大学交互艺术与技术学院](https://www.sfu.ca/siat.html)取得博士学位，导师为 [Wolfgang Stuerzlinger 教授](https://vvise.iat.sfu.ca/people/wolfgang-stuerzlinger)。

[中文简历](/zh/cv/) · [英文简历](/cv/) · [报告地图](/zh/talkmap.html) · [东方理工官网](https://www.eitech.edu.cn/)
