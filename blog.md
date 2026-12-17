---
layout: default
title: Blog
description: Notes, write-ups, and technical thoughts.
permalink: /blog/
---

<div class="post">
  <div class="header-bar">
    <h1>Blog</h1>
    <h2>Notes, write-ups, and technical thoughts</h2>
  </div>

  {% assign all_tags = "" | split: "" %}
  {% for post in site.posts %}
    {% for tag in post.tags %}
      {% unless all_tags contains tag %}
        {% assign all_tags = all_tags | push: tag %}
      {% endunless %}
    {% endfor %}
  {% endfor %}

  {% if all_tags.size > 0 %}
  <div class="tag-category-list">
    <ul>
      {% for tag in all_tags %}
      <li><span class="tag-label">#{{ tag }}</span></li>
      {% unless forloop.last %}<li class="sep" aria-hidden="true">•</li>{% endunless %}
      {% endfor %}
    </ul>
  </div>
  {% endif %}

  <ul class="post-list">
    {% for post in site.posts %}
    {% assign words = post.content | number_of_words %}
    {% assign read_time = words | divided_by: 180 | plus: 1 %}
    <li>
      <h3>
        <a class="post-title" href="{{ post.url | relative_url }}">{{ post.title }}</a>
      </h3>
      {% if post.excerpt %}
      <p class="excerpt">{{ post.excerpt | strip_html | truncatewords: 30 }}</p>
      {% endif %}
      <p class="post-meta">
        {{ read_time }} min read &nbsp;·&nbsp; {{ post.date | date: "%B %-d, %Y" }}
      </p>
      {% if post.tags.size > 0 %}
      <p class="post-tags">
        <span class="tag-item">{{ post.date | date: "%Y" }}</span>
        {% for tag in post.tags %}
          &nbsp;·&nbsp; <span class="tag-item">#{{ tag }}</span>
        {% endfor %}
      </p>
      {% endif %}
    </li>
    {% endfor %}
  </ul>
</div>
