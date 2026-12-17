---
layout: default
title: null
wide: true
---

<div class="about-layout">
  <aside class="side-art">
    <figure>
      <img src="{{ '/assets/img/left-side.jpg' | relative_url }}" alt="We Bare Bears peeking down" loading="eager">
    </figure>
  </aside>

  <div class="post">
  <header class="post-header">
    <h1 class="post-title"><strong>{{ site.title }}</strong></h1>
    <p class="desc">
      {%- assign has_link = false -%}
      {%- if site.author.scholar and site.author.scholar != "" -%}
        <a href="{{ site.author.scholar }}" target="_blank" rel="noopener noreferrer">Scholar</a>.{% assign has_link = true %}
      {%- endif -%}
      {%- if site.author.linkedin and site.author.linkedin != "" -%}
        {% if has_link %} {% endif %}<a href="{{ site.author.linkedin }}" target="_blank" rel="noopener noreferrer">LinkedIn</a>.{% assign has_link = true %}
      {%- endif -%}
      {%- if site.author.github and site.author.github != "" -%}
        {% if has_link %} {% endif %}<a href="https://github.com/{{ site.author.github }}" target="_blank" rel="noopener noreferrer">GitHub</a>.{% assign has_link = true %}
      {%- endif -%}
      {%- if site.author.email and site.author.email != "" -%}
        {% if has_link %} {% endif %}<a href="mailto:{{ site.author.email }}">Email</a>.
      {%- endif -%}
    </p>
  </header>

  <article class="about">
    <div class="profile float-right">
      <figure>
        <img src="{{ '/assets/img/profile.jpg' | relative_url }}" alt="{{ site.author.name }}" loading="eager">
      </figure>
    </div>

    <div class="clearfix">
      <p>
        Hi! I'm Siddharth, an Electrical Engineering Dual Degree (B.Tech + M.Tech) student at
        <strong>IIT Madras</strong>. I work at the hardware–software boundary across RISC-V
        SoC design and verification, FPGA networking, embedded systems, and applied machine learning.
      </p>
      <p>
        I'm part of the 2027 VLSI Society of India 1-TOPS Tapeout Cohort taking an RV32IMC SoC
        from SystemVerilog RTL to TSMC 28 nm silicon, and I previously interned at Texas Instruments
        developing Zephyr RTOS SoC drivers. On the research side, I work with
        Prof. Andrew Thangaraj on semantic smoothing for language models.
      </p>
      <p>
        This site is where I keep my <a href="{{ '/projects/' | relative_url }}">projects</a>,
        share occasional <a href="{{ '/blog/' | relative_url }}">blog posts</a>, and host my
        <a href="{{ site.cv_url | relative_url }}">CV</a>.
      </p>
    </div>

    <h2>News</h2>
    <div class="news">
      <table class="news-table">
        {% for item in site.data.news %}
        <tr>
          <th scope="row">{{ item.date }}</th>
          <td>{{ item.content | markdownify | remove: '<p>' | remove: '</p>' }}</td>
        </tr>
        {% endfor %}
      </table>
    </div>

    <h2><a href="{{ '/blog/' | relative_url }}" class="section-heading-link">Latest Posts</a></h2>
    <div class="news">
      <table class="news-table">
        {% for post in site.posts limit:5 %}
        <tr>
          <th scope="row">{{ post.date | date: "%b %-d, %Y" }}</th>
          <td><a class="news-title" href="{{ post.url | relative_url }}">{{ post.title }}</a></td>
        </tr>
        {% endfor %}
      </table>
    </div>
  </article>
  </div>
</div>
