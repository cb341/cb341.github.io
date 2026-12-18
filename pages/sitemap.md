---
title: Sitemap
layout: base
permalink: /sitemap/
---

# Sitemap

## Pages
{%- for page in site.pages %}
  {%- if page.title and page.url != "/sitemap/" and page.sitemap != false %}
- [{{ page.title }}]({{ page.url }})
  {%- endif %}
{%- endfor %}

## Writing
{%- assign recent_posts = site.posts | slice: 0, 10 %}
{%- assign writing = recent_posts | concat: site.data.writeups | sort: "date" | reverse %}
{%- for entry in writing %}
- <a href="{{ entry.url | escape }}">{{ entry.title | escape }}</a>{% if entry.source_url %} (PDF){% endif %}{% if entry.draft %} [draft]{% endif %}
{%- endfor %}

## Projects
{%- for project in site.projects %}
- [{{ project.title }}]({{ project.url }})
{%- endfor %}

## Gallery
{%- for item in site.gallery %}
- [{{ item.title }}]({{ item.url }})
{%- endfor %}

## Other
- [RSS Feed](/rss.xml)
