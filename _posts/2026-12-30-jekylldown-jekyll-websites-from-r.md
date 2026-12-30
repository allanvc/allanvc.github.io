---
layout: post
title: '''jekylldown'' - Jekyll websites from R'
date: '2026-12-30'
author: Allan Quadros
tags:
- jekylldown
- Jekyll
- blogdown
- R Markdown
- Quarto
categories: R
---

## jekylldown - Jekyll websites from R

For years, this website was built with {blogdown} and Hugo. It is now a Jekyll site, and I still write my posts in R Markdown and build the site without leaving R. The package that makes this possible is **jekylldown**, which has been on CRAN since October.

In short, jekylldown does for Jekyll what blogdown does for Hugo: it creates, previews, customizes, and builds websites whose posts are written in R Markdown or Quarto.

### Why Jekyll?

My reason was a theme. [al-folio](https://github.com/alshedivat/al-folio){:target="_blank"} is very popular among academics, and it generates the publications page from a BibTeX file. My old page was hand-written HTML, and every new paper meant copying and pasting another block of it. With al-folio, I add one BibTeX entry and I am done.

The second reason is GitHub Pages, which has a long history with Jekyll. I push the sources, GitHub builds the site, and there is no folder of rendered HTML to keep in the repository.

### Creating a site


{% highlight r %}
install.packages("jekylldown")
library(jekylldown)

check()                      # what is installed, what is missing
new_site("my-site", theme = "al-folio", demo = FALSE)
bundle_install("my-site")    # once, only for local previews (needs Ruby)
{% endhighlight %}

With `demo = FALSE`, the site starts without the demo content of the theme. `new_site()` also supports the Chirpy, Minimal Mistakes, and minima themes. This is what a fresh al-folio site looks like:

<center>
<img alt="A fresh al-folio site created with jekylldown" style="max-width: 100%; width: 700px;" src="{{ site.baseurl }}/assets/img/posts/2026-12-30-jekylldown/scaffold-alfolio.png" />
</center>

### Writing a post


{% highlight r %}
new_post("My first post", dir = "my-site", categories = "R")
serve_site("my-site")
{% endhighlight %}

`new_post()` creates an `.Rmd` file in the `_source/` folder; use `format = "qmd"` if you prefer Quarto. `serve_site()` opens a live preview that is rebuilt every time you save. When a post is knitted, its code and output go into a plain Markdown file in `_posts/`, and its figures into `assets/img/posts/`. Jekyll only sees those files, so nothing else sits between R and Jekyll.

### Do I need Ruby?

It depends on what you want to do:

|Task|Ruby needed on your computer?|
|----|-----------------------------|
|Create a site and knit posts|No|
|Publish with GitHub Pages/Actions|No, GitHub runs Jekyll for you|
|Preview or build the site locally|Yes|
{: .table}

If you do want the local preview, `check()` tells you what is missing. On Windows, `install_ruby()` (which needs the {archive} package) sets up Ruby and Jekyll in a private folder, without admin rights. The al-folio theme also needs git, and `install_git()` takes care of that. On Linux and macOS, the [README](https://github.com/allanvc/jekylldown#getting-jekyll-running){:target="_blank"} has the few commands you need.

### Moving from blogdown

This is the part I needed the most. One function converts an existing blogdown/Hugo site:


{% highlight r %}
migrate_hugo(
  from  = "path/to/my-hugo-site",    # never modified
  to    = "path/to/my-new-site",
  theme = "al-folio"
)
{% endhighlight %}

It converts posts, menu pages, images, common shortcodes, and social links. It also looks for DOIs in your publications page and builds the BibTeX file from them. At the end, it reports what still needs your attention, because some things always do. These are the old and new versions of my own site:

<center>
<img alt="My website before (Hugo) and after (Jekyll with al-folio) the migration" style="max-width: 100%; width: 680px;" src="{{ site.baseurl }}/assets/img/posts/2026-12-30-jekylldown/before-after.png" />
<br><em>My website before (left) and after (right) running migrate_hugo().</em>
</center>

### Publishing, and a feed for R-Bloggers

al-folio and Chirpy come with a GitHub Actions workflow. For the other themes, `use_pages_workflow()` adds one. You choose the Pages source once, in the settings of the GitHub repository (the README says which one for each theme). After that, publishing is a `git push`.

> **Note for al-folio sites (December 30, 2026).** The deploy workflow that comes with al-folio asks for Ruby 3.3.5, which GitHub's newest runners do not provide, so the first deploy stops at "Setup Ruby" ([al-folio issue #3706](https://github.com/alshedivat/al-folio/issues/3706){:target="_blank"}). Before your first push, open `.github/workflows/deploy.yml` in your site and change `ruby-version: "3.3.5"` to `ruby-version: "3.3"`. The next version of jekylldown will do this for you.

And if you want your posts on R-Bloggers, there is a function for that too:


{% highlight r %}
use_r_bloggers(dir = "my-site")
{% endhighlight %}

It creates a full-text feed containing only your posts in the R category, adds the link back to R-Bloggers to your al-folio blog page (for other themes, it prints the snippet for you to place), and gives you the feed address to submit. This very post is in a feed created that way.

### Try it

If you have a blogdown site and have been curious about Jekyll, I would love to hear how the migration goes. Bug reports and suggestions are welcome on GitHub.

* CRAN version: [https://cran.r-project.org/package=jekylldown](https://cran.r-project.org/package=jekylldown){:target="_blank"}
* Dev version: [https://github.com/allanvc/jekylldown](https://github.com/allanvc/jekylldown){:target="_blank"}
