---
layout: archive
title: "孙军渭 · 个人简历"
lang: zh-CN
permalink: /zh/cv/
author_profile: true
---

{% include download-cv.html %}

<h2 id="education">教育背景</h2>

- **人机交互博士**，西蒙菲莎大学交互艺术与技术学院，2019 年。导师 [Wolfgang Stuerzlinger](https://vvise.iat.sfu.ca/people/wolfgang-stuerzlinger)。[博士论文](/publications/2019-09-23-SFUThesis)
- **计算机科学硕士**，西安大略大学，2012 年，研究机器学习与计算机视觉。导师 [Olga Veksler](https://cs.uwaterloo.ca/~oveksler/)。[硕士论文](/publications/2012-12-21-UWOThesis)
- **智能科学与技术学士**，北京大学，2011 年。

<h2 id="work-experience">工作与科研经历</h2>

* **副研究员**，宁波数字孪生（东方理工）研究院 · 2026 年 1 月至今
  * 在市重点实验室项目中研究[多模态三维模型生成与沉浸式编辑](/zh/research/#scene-generation)，包括在 VR 中用语音修改模型、用虚拟手编辑模型爆炸图。
  * 牵头研究如何通过可穿戴设备的第一视角视频识别工业装配中的物体与动作。
  * 牵头申报城市可信数字孪生和沉浸式三维建模两项课题，均已立项。
* **主讲教师**，多伦多大学 · 2025 年 9–12 月
  * 主讲 [CCT 202 人机传播](/teaching/2025-uoft-cct202)，涵盖感知、传播理论及人工智能与扩展现实中的伦理和隐私问题。
* **研究科学家**，华为人机交互实验室 · 2019 年 10 月至 2025 年 4 月
  * 带领五人团队完成[华为灵犀指向遥控器](/patents/2024-09-19-Devices)从原型到量产的研发，使用 Python 和 TensorFlow 开展触屏输入分类研究。
  * 指导两名硕士实习生完成三项三维操作和笔式输入研究，与高校合作开展虚拟现实与可穿戴交互实验并发表论文。
* **研究助理**，西蒙菲莎大学 VVISE 实验室 · 2014 年 9 月至 2019 年 9 月
  * 使用 Unity、C# 和 GPU 编程开发[三维定位技术](/publications/2016-10-15-Sliding)，将[滑动操作扩展至虚拟现实](/publications/2019-11-12-SlideVR)，并[比较不同输入设备](/publications/2018-08-10-Input)。
  * 使用 Python、JMP 和 SPSS 分析用户实验数据，通过[会议报告](/zh/talks/)、演示和海报展示成果。
* **学生志愿者**，ACM SIGGRAPH · 2018 年 8 月
  * 累计为参会者提供 25 小时的现场服务。
* **研究助理**，约克大学 · 2013 年 9 月至 2014 年 8 月
  * 实现三维操作技术，比较不同输入法在开启与关闭自动纠错时的文本输入表现。
* **研究助理**，西安大略大学 · 2011 年 9 月至 2012 年 12 月
  * 使用 C++ 和 MATLAB 识别组织切片中的癫痫病灶，在研究数据集上的准确率为 93.3%。另用 MATLAB 进行视频人体动作分类。

<h2 id="awards">荣誉与奖励</h2>

- 2024 年，华为 HarmonyOS 创新大赛一等奖
- 2022 年，华为协作共赢奖
- 2021 年，华为周边支持奖与共克时艰奖
- 2019 年、2017 年，西蒙菲莎大学研究生奖学金
- 2019 年、2018 年、2016 年，西蒙菲莎大学交互艺术与技术学院差旅及小额科研资助
- 2016 年，[ACM SUI 最佳展示奖](https://sigmr.vrsj.org/SUI2016/award.html)
- 2010 年，北京大学数学建模与计算机应用竞赛三等奖
- 2009 年，北京大学程序设计竞赛三等奖
- 2007 年，中国数学奥林匹克铜牌

## 学术服务

**技术程序委员会委员**　[2025 年国际扩展现实会议（ICXR 2025）](https://icxr.net/2025/committeePC.html)

### 会议审稿

{% include review-years.html %}

## 教学经历

<ul class="cv-records">
{% for course in site.teaching reversed %}
<li><strong class="archive__item-title"><a href="{{ course.url }}">{{ course.title }}</a></strong> · {{ course.period }}<br>{{ site.data.summary_zh[course.url] }}</li>
{% endfor %}
</ul>

## 论文与学位论文

<ul class="cv-records">
{% for post in site.publications reversed %}
{% include archive-single-cv.html %}
{% endfor %}
</ul>

## 专利

{% include patent-list.html cv=true %}

## 学术报告

[查看报告地图](/zh/talkmap.html)

<ul class="cv-records">
{% for talk in site.talks reversed %}
<li><strong class="archive__item-title"><a href="{{ talk.url }}">{{ talk.title }}</a></strong> · {{ talk.date | date: "%Y年%m月%d日" }}<br>{{ talk.venue }} · {{ talk.location }}</li>
{% endfor %}
</ul>

[教学经历](/zh/teaching/) · [论文检索](/zh/publications/) · [专利检索](/zh/patents/) · [学术报告](/zh/talks/)
