---
layout: page
title: "Syed Muhammad Kamran"
description: "Editor-in-Chief of Pakistan Report; Economics, Business & Technology Desk"
---

**{{ site.data.pr_kamran.designation }}**

{{ site.data.pr_kamran.bio }}

## Editorial desks

- [Economy Desk](/author/economy-desk/)
- [Business Desk](/author/business-desk/)
- [Technology Desk](/author/technology-desk/)

## Latest articles

{% assign authored_posts = site.posts | where: "author", page.title %}
<ul>
{% for story in authored_posts limit:10 %}
  <li><time datetime="{{ story.date | date_to_xmlschema }}">{{ story.date | date: "%B %-d, %Y" }}</time> — <a style="color:var(--green);text-decoration:underline;text-underline-offset:3px" href="{{ story.url | relative_url }}">{{ story.title | escape }}</a></li>
{% endfor %}
</ul>

<script type="application/ld+json">
{
  "@context": "https://schema.org",
  "@type": "ProfilePage",
  "url": {{ page.url | absolute_url | jsonify }},
  "mainEntity": {
    "@type": "Person",
    "@id": {{ page.url | absolute_url | append: "#person" | jsonify }},
    "name": {{ page.title | jsonify }},
    "url": {{ page.url | absolute_url | jsonify }},
    "jobTitle": {{ site.data.pr_kamran.editorial_role | jsonify }},
    "worksFor": {"@type":"Organization","name":"Pakistan Report","url":{{ site.url | append: "/" | jsonify }}},
    "description": {{ site.data.pr_kamran.bio | jsonify }}
  }
}
</script>
