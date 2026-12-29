---
layout: archive
title: "CV"
permalink: /cv/
author_profile: true
redirect_from:
  - /resume
---

{% include base_path %}

{% include download-cv.html %}

Education
------
* **[Ph.D. in Human-Computer Interaction](/publications/2019-09-23-SFUThesis)**, Simon Fraser University, 2019
* **[M.Sc. in Computer Science](/publications/2012-12-21-UWOThesis)**, Western University, 2012 (machine learning and computer vision, supervised by Dr. Olga Veksler)
* **B.Sc. in Intelligence Science and Technology**, Peking University, 2011

Work experience
------
* **Associate Research Fellow**, Ningbo Institute of Digital Twin, Eastern Institute of Technology · Jan 2026 – Present
  * Study how people guide generative models to [create and edit 3D scenes](/research/#scene-generation) as part of a municipal key laboratory project.
  * Lead research on wearable devices that recognize objects and detect actions in first-person video for industrial assembly.
  * Led the development of two successful proposals on trustworthy digital twins for cities and immersive tools for creating 3D scenes.

* **Sessional Instructor**, University of Toronto · Sep–Dec 2025
  * Taught [CCT 202 – Human-Machine Communication]({{ base_path }}/teaching/2025-uoft-cct202), covering perception, communication theory, ethics and privacy in AI and extended reality.

* **Research Scientist**, Huawei HMI Lab · Oct 2019 – Apr 2025
  * Led a five-person team that developed the [Huawei Lingxi pointing remote](/patents/2024-09-19-Devices), from early prototypes through production.
  * Led a touchscreen input classification project using Python and TensorFlow.
  * Mentored two master’s interns on three projects in 3D manipulation and pen input, from project planning to publication.
  * Collaborated with university researchers on interaction techniques for virtual reality and wearable devices. Designed user studies and co-authored papers published at CHI and UbiComp.

* **Research Assistant**, VVISE Lab, Simon Fraser University · Sep 2014 – Sep 2019
  * Used Unity, C#, and GPU programming to develop [two techniques for positioning 3D objects](/publications/2016-10-15-Sliding).
  * Adapted [object sliding to VR](/publications/2019-11-12-SlideVR) and compared [input devices for 3D positioning](/publications/2018-08-10-Input).
  * Conducted user studies and analyzed the results in Python, JMP and SPSS.
  * Presented my work through [talks](/talks/), demos and posters at multiple academic conferences.

* **Student Volunteer**, ACM SIGGRAPH 2018 · Aug 2018
  * Assisted conference attendees during 25 hours of volunteer shifts.

* **Research Assistant**, York University · Sep 2013 – Aug 2014
  * Implemented an efficient 3D manipulation technique.
  * Compared text entry across input methods with and without autocorrection.

* **Research Assistant**, Western University · Sep 2011 – Dec 2012
  * Developed a classifier in C++ and MATLAB to identify epilepsy lesions in digitized histology images. It achieved 93.3% accuracy on the study dataset.
  * Classified different human actions from video sequences with machine learning methods using MATLAB.

<h2 id="awards">Awards and honors</h2>

{% include awards.html full=true %}

## Academic service

**Technical Program Committee member** — [International Conference on Extended Reality (ICXR 2025)](https://icxr.net/2025/index.html).

### Peer review

<ul class="academic-log">
<li><span>2026</span><div>CHI, IEEE VR</div></li>
<li><span>2025</span><div>CHI (Papers and Late-Breaking Work), Creativity &amp; Cognition (Posters and Technical Demonstrations), ISMAR, SUI, UIST</div></li>
<li><span>2022</span><div>DIS, IEEE VR</div></li>
<li><span>2021</span><div>CSCW, IEEE VR, VRST</div></li>
<li><span>2020</span><div>CHI (Late-Breaking Work), VRST (Posters and Demos)</div></li>
<li><span>2017</span><div>Graphics Interface (HCI)</div></li>
<li><span>2016</span><div>VRST</div></li>
</ul>


Teaching
------
<ul class="cv-records">
{% for course in site.teaching reversed %}
<li><strong class="archive__item-title"><a href="{{ base_path }}{{ course.url }}">{{ course.title }}</a></strong> · <span class="entry-meta">{{ course.period | default: course.date | escape }}</span><br>
{% if course.type == "Sessional Instructor" %}{{ course.type }}, {% endif %}{{ course.venue }}{% if course.course_name %} · {{ course.course_name }}{% endif %}</li>
{% endfor %}
</ul>

Publications
------
  <ul class="cv-records">{% for post in site.publications reversed %}
    {% include archive-single-cv.html %}
  {% endfor %}</ul>

Patents
------
{% include patent-list.html cv=true %}

Talks
------
[View talk locations on the map](/talkmap.html)

  <ul class="cv-records">{% for post in site.talks reversed %}
    {% include archive-single-talk-cv.html %}
  {% endfor %}</ul>
