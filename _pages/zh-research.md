---
layout: archive
title: "研究方向"
lang: zh-CN
permalink: /zh/research/
author_profile: true
---

我研究人如何创建、操作和理解虚拟环境。我的工作通常从一个具体的交互问题出发，制作可以操作的原型，再通过用户实验比较不同设计。

<h2 id="scene-generation">多模态三维模型生成与 VR 沉浸式编辑</h2>

在市重点实验室项目中，我研究如何让用户结合多种输入方式生成三维模型，并在虚拟现实中直接与模型交互，边观察边修改。

用户可以用语音描述想要的改动，也可以用虚拟手直接操作模型。比如，编辑装配模型的爆炸图时，用户可以用虚拟手拉开零部件，调整它们之间的距离，让装配关系更清晰。

## 城市数字孪生与第一视角感知

我在[宁波数字孪生（东方理工）研究院](https://idt.eitech.edu.cn/)研究城市数字孪生的可信性。在另一项与产业伙伴合作的研究中，我们使用工人佩戴的设备拍摄装配过程。除了识别画面里的工具和零件，还要判断工人正在进行哪一步操作。

## 三维交互

[SHIFT-Sliding 和 DEPTH-POP](/publications/2016-10-15-Sliding) 让用户用鼠标将物体抬离表面，并把它放到三维场景中不同深度的位置。我们随后将沿表面滑动的操作扩展到了[虚拟现实](/publications/2019-11-12-SlideVR)。

{% include research-figure.html file="sliding.jpg" w="2144" h="612" paper="/publications/2016-10-15-Sliding" source="SUI 2016 · 图 1" caption="左图和中图展示 SHIFT-Sliding 如何改变滑动平面。右图中，用户保持光标不动，滚动鼠标滚轮，用 DEPTH-POP 在四个位置之间移动方块。" %}

[Solar-Casting](/publications/2021-08-30-Solar) 帮助用户在 VR 中选中被遮挡的物体。

{% include research-figure.html file="solar.jpg" w="2238" h="409" paper="/publications/2021-08-30-Solar" source="Solar-Casting · INTERACT 2021" caption="在手机屏幕上向上滑动，扩大球形区域。区域内进入视野的遮挡物变为半透明，露出红色目标。" %}

## 虚拟现实中的技能学习

我也通过乒乓球研究[现实训练如何影响虚拟比赛表现](/publications/2024-10-21-Pinging)，以及[教练如何在虚拟环境中指导初学者](/publications/2026-11-03-HumanCoach)。

{% include research-figure.html file="tennis.png" w="1238" h="608" paper="/publications/2024-10-21-Pinging" source="Pinging Between Worlds · ISMAR 2024" caption="实体球桌（A）、佩戴头显的参与者（B）和参与者看到的虚拟球场（C）。" %}

## 从触控笔到耳戴设备

[PenShaft](/publications/2021-05-27-PenShaft) 让触摸屏既能识别笔尖，也能识别贴在屏幕上的笔杆。耳戴设备上的操作空间更小，我们因此研究人们偏好在[耳周哪些位置做单手滑动手势](/publications/2026-06-06-EarableSwipes)。

{% include research-figure.html file="pen.jpg" w="1166" h="331" paper="/publications/2021-05-27-PenShaft" source="PenShaft · AH 2021" caption="笔杆上的导电条让触摸屏感知笔杆。改变笔的倾角，接触点也随之变化。" %}

同一个轻触动作，能否通过改变位置来触发不同指令？我们研究了用户如何[在耳周不同区域做手势](/publications/2024-03-06-Earable)，无需直接触碰耳机。

{% include research-figure.html file="ear.png" w="3000" h="1000" paper="/publications/2024-03-06-Earable" source="IMWUT 2024 · 图 1a" caption="从左到右，同样的轻触动作分别落在颧骨、太阳穴和下颌。" %}

<h2 id="industry">华为产业研发</h2>

**灵犀指向遥控器**　我带领由硬件、人因和软件研究人员组成的五人团队，围绕大屏指向与标注完成原型开发和产品量产。相关专利 · [美国](/patents/2024-09-19-Devices) · [中国](/patents/CN118355357A/)

{% include remote-figures.html %}

**触屏感知**　我在安卓平板上开发基于电容感知的物体检测原型，并负责使用深度学习区分触屏输入的项目。

**校企合作**　我参与华为与滑铁卢大学联合实验室等合作项目，指导两名硕士实习生开展三维操作和笔式交互研究，相关成果发表为三篇同行评审论文。

[全部论文](/zh/publications/) · [专利](/zh/patents/)
