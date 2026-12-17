---
layout: default
title: Projects
description: Things I've built across RTL, SoC verification, FPGA systems, and ML.
permalink: /projects/
---

<div class="post">
  <header class="post-header">
    <h1 class="post-title">Projects</h1>
    <p class="desc">A selection of things I've built across RTL design, SoC verification, embedded systems, and ML.</p>
  </header>

  <ul class="project-list">
    {% assign projects = site.data.projects | sort: "year" | reverse %}
    {% for p in projects %}
    <li class="project">
      <div class="project-head">
        <h3>
          {% if p.url != "" and p.url %}<a href="{{ p.url }}">{{ p.name }}</a>{% else %}{{ p.name }}{% endif %}
        </h3>
        {% if p.year %}<span class="year">{{ p.year }}</span>{% endif %}
      </div>
      <p>{{ p.description }}</p>
      <div class="project-foot">
        {% for t in p.tags %}<span class="tag">#{{ t }}</span>{% endfor %}
        {% if p.source != "" and p.source %}<a class="src" href="{{ p.source }}" target="_blank" rel="noopener noreferrer">source ↗</a>{% endif %}
      </div>
    </li>
    {% endfor %}
  </ul>
</div>
