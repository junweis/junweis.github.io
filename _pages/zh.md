---
layout: single
title: "孙军渭 Junwei Sun"
permalink: /zh/
lang: zh-CN
author_profile: true
share: false
description: "孙军渭，宁波数字孪生（东方理工）研究院副研究员，研究多模态三维模型生成与沉浸式编辑、城市数字孪生、虚拟现实和可穿戴设备。"
---

<div class="profile-kicker">人机交互 · <a href="/" lang="en">English</a></div>

我是孙军渭，现任[宁波数字孪生](https://idt.eitech.edu.cn/)（[东方理工](https://www.eitech.edu.cn/)）研究院副研究员。我的研究关注人如何与智能系统交互，尤其是如何通过多模态输入生成三维模型，并在虚拟现实中与模型交互、编辑模型。

{% include stats.html %}
<div class="research-totals">
<a href="/zh/publications/"><strong>{{ site.publications.size | minus: theses }}</strong>学术论文</a>
<a href="/zh/patents/"><strong>{{ grants | plus: china_grants }}</strong>中美授权专利</a>
<a href="/zh/talks/"><strong>{{ site.talks.size }}</strong>学术报告</a>
<a href="/zh/teaching/"><strong>{{ courses }}</strong>主讲课程</a>
</div>

{% include news.html %}

## 研究方向

**[多模态三维模型生成与沉浸式编辑](/zh/research/#scene-generation)**　我在市重点实验室项目中研究如何让用户在 VR 中用语音修改模型，或用虚拟手调整零部件的位置，编辑模型的爆炸图。

**数字孪生与可穿戴感知**　我研究城市数字孪生的可信性，也与产业伙伴合作，利用工人佩戴的设备采集第一视角视频，识别装配过程中的工具、零件和操作动作。

### 代表性工作

**三维交互**　[SHIFT-Sliding 和 DEPTH-POP](/publications/2016-10-15-Sliding) 让用户用鼠标将物体抬离表面，并把它放到三维场景中不同深度的位置。

{% include research-figure.html file="sliding.jpg" w="2144" h="612" paper="/publications/2016-10-15-Sliding" source="SUI 2016 · 图 1" caption="左图和中图展示 SHIFT-Sliding 如何改变滑动平面。右图中，用户保持光标不动，滚动鼠标滚轮，用 DEPTH-POP 在四个位置之间移动方块。" %}

[Solar-Casting](/publications/2021-08-30-Solar) 帮助用户在 VR 中选中被遮挡的物体。

{% include research-figure.html file="solar.jpg" w="2238" h="409" paper="/publications/2021-08-30-Solar" source="Solar-Casting · INTERACT 2021" caption="在手机屏幕上向上滑动，扩大球形区域。区域内进入视野的遮挡物变为半透明，露出红色目标。" %}

**笔式与触控交互**　[PenShaft](/publications/2021-05-27-PenShaft) 让用户用无源触控笔的笔杆操作触摸屏。

{% include research-figure.html file="pen.jpg" w="1166" h="331" paper="/publications/2021-05-27-PenShaft" source="PenShaft · AH 2021" caption="笔杆上的导电条让触摸屏感知笔杆。改变笔的倾角，接触点也随之变化。" %}

**耳戴设备交互**　同一个轻触动作，能否通过改变位置来触发不同指令？我们研究了用户如何[在耳周不同区域做手势](/publications/2024-03-06-Earable)，无需直接触碰耳机。

{% include research-figure.html file="ear.png" w="3000" h="1000" paper="/publications/2024-03-06-Earable" source="IMWUT 2024 · 图 1a" caption="从左到右，同样的轻触动作分别落在颧骨、太阳穴和下颌。" %}

**虚拟现实中的技能学习**　我们研究[教练如何指导初学者在 VR 中练习乒乓球](/publications/2026-11-03-HumanCoach)，以及[现实训练如何影响虚拟比赛表现](/publications/2024-10-21-Pinging)。

{% include research-figure.html file="tennis.png" w="1238" h="608" paper="/publications/2024-10-21-Pinging" source="Pinging Between Worlds · ISMAR 2024" caption="实体球桌（A）、佩戴头显的参与者（B）和参与者看到的虚拟球场（C）。" %}

[研究项目](/zh/research/) · [论文与学位论文](/zh/publications/) · [专利检索](/zh/patents/)

## 产业与教学

在华为多伦多人机交互实验室工作期间，我带领五人团队完成了[灵犀指向遥控器](/patents/2024-09-19-Devices)从原型到量产的研发。我的[专利](/zh/patents/)还涉及触控输入、可穿戴设备和多屏交互。我也指导了两名硕士实习生，研究三维操作与笔式交互。

{% include remote-figures.html %}

我曾在多伦多大学主讲[人机传播](/teaching/2025-uoft-cct202)，在西蒙菲莎大学主讲[艺术与设计中的多媒体编程](/teaching/2017-sfu-instructor)，通过现场编程和游戏项目帮助设计专业学生学习 Java。

## 主要荣誉

- 2024 年，华为 HarmonyOS 创新大赛一等奖
- 2019 年、2017 年，西蒙菲莎大学研究生奖学金
- 2016 年，[ACM SUI 最佳展示奖](https://sigmr.vrsj.org/SUI2016/award.html)，获奖作品为 SHIFT-Sliding and DEPTH-POP for 3D Positioning

[全部荣誉与奖励](/zh/cv/#awards)

<section class="career" id="timeline" aria-labelledby="career-title">
<h2 id="career-title">求学与工作经历</h2>
{% for step in site.data.career %}
<details>
<summary><span>{{ step.period | replace: 'present', '至今' }}</span><strong>{{ step.place_zh | default: step.place }}</strong></summary>
<p>{{ step.role_zh | default: step.role }} <a href="{{ step.url | replace: '/research/', '/zh/research/' | replace: '/cv/', '/zh/cv/' }}">查看详情</a></p>
</details>
{% endfor %}
</section>

## 个人背景

我出生于天津，本科就读于[北京大学](https://www.pku.edu.cn/)智能科学与技术专业，随后在[加拿大西安大略大学计算机科学系](https://www.csd.uwo.ca/)攻读硕士学位，在 [Olga Veksler](https://cs.uwaterloo.ca/~oveksler/) 教授的指导下研究医学图像分类。我在[西蒙菲莎大学交互艺术与技术学院](https://www.sfu.ca/siat.html)取得博士学位，导师为 [Wolfgang Stuerzlinger 教授](https://vvise.iat.sfu.ca/people/wolfgang-stuerzlinger)。

[中文简历](/zh/cv/) · [英文简历](/cv/) · [学术报告](/zh/talks/) · [教学经历](/zh/teaching/) · [报告地图](/zh/talkmap.html)
