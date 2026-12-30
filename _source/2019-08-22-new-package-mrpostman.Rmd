---
layout: post
title: '''mRpostman'' - IMAP Tools for R in a Tidy Way'
date: '2019-08-22'
author: Allan Quadros
tags:
- mRpostman
- IMAP
- e-mail
categories: R
---

## mRpostman - IMAP Tools for R in a Tidy Way

<center>
<img alt="mRpostman hex logo" width="200" src="{{ site.baseurl }}/assets/img/posts/2019-08-22-new-package-mrpostman/img/mRpostman.png" />
</center>

__mRpostman__ is an __R__ package that helps you connect to your IMAP (Internet Message Access Protocol) server and run commands such as listing mailboxes and searching for and fetching messages, in a tidy way. It relies on {curl} to issue the IMAP commands.

So far, `mRpostman` has been tested with Gmail, Yahoo Mail, and AOL Mail, but it should also work with other providers. I would be happy to hear about your experience with them.

**Update (December 2026):** when this post was written, you had to enable "less secure apps access" in your mail account. Gmail has since removed that option, so you now need an app password or OAuth 2.0.

A [detailed vignette](https://allanvc.github.io/mRpostman/articles/basics.html){:target="_blank"} shows how to use the package.

That's all!

* Official website: https://allanvc.github.io/mRpostman
* CRAN version: https://cran.r-project.org/package=mRpostman
* Dev version: https://github.com/allanvc/mRpostman

