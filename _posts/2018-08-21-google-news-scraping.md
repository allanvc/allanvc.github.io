---
layout: post
title: Scraping Google News with 'rvest'
date: '2018-08-21'
author: Allan Quadros
tags:
- rvest
- web scraping
- GoogleNews
categories: R
---

## Scraping Google News with `rvest` (2020 update)

Updated in December 2020. The results below are from that date: Google News has since changed its HTML, so the class names used here no longer match, but the approach is the same.

This is an enhanced and substantially different version of the original article published in R-Bloggers in 2018.

---

This is an example of how to scrape the Google News website with the `rvest` package. 

First, take a look at the [Google News website](https://news.google.com/){:target="_blank"}, which I reproduce below:

<!-- ![](/post/web-scrap/![](/web-scrap/2018-08-21-google_news_scraping_files/google_news_screenshot.png)2018-08-21-google_news_scraping_files/google_news_screenshot.png) -->

![]({{ site.baseurl }}/assets/img/posts/2018-08-21-google-news-scraping/img/screenshot1.png){: width="100%"}

Notice the Google Chrome **DevTools** on the right side of the page. We need them to identify the *HTML nodes* of interest, which are passed as arguments to the `rvest` functions. You can open them by pressing the **F12** key.

The idea is to extract the news outlet (vehicle), the time elapsed since the news was published (time), and the main headline (headline).

The code and comments are presented below: 


{% highlight r %}
# loading the packages:
library(dplyr) # for pipes and the data_frame function
library(rvest) # webscraping
library(stringr) # to deal with strings and to clean up our data
{% endhighlight %}



{% highlight r %}
# extracting the whole website
google <- read_html("https://news.google.com/")
{% endhighlight %}


As we can see, the Google News website is divided into rectangular chunks of headlines and other information. Our strategy is to scrape the whole chunks first and then, for each chunk, scrape the information of interest: vehicle, time, and headline.

We start with the chunks. The "inspect" tool of the browser shows that the _"article"_ HTML node identifies each one.

![]({{ site.baseurl }}/assets/img/posts/2018-08-21-google-news-scraping/img/screenshot2.png){: width="100%"}



{% highlight r %}
# extracting the headlines
# and using stringr for cleaning
article_all <- google %>% html_nodes("article")

article_all
{% endhighlight %}

```text
## {xml_nodeset (47)}
##  [1] <article class=" MQsxIb xTewfe R7GTQ keNKEd j7vNaf Cc0Z5d EjqUne" jscont ...
##  [2] <article class=" MQsxIb xTewfe tXImLc R7GTQ keNKEd keNKEd  dIehj EjqUne" ...
##  [3] <article class=" MQsxIb xTewfe tXImLc R7GTQ keNKEd keNKEd  dIehj EjqUne" ...
##  [4] <article class=" MQsxIb xTewfe tXImLc R7GTQ keNKEd keNKEd  dIehj EjqUne" ...
##  [5] <article class=" MQsxIb xTewfe tXImLc R7GTQ keNKEd keNKEd  dIehj EjqUne" ...
##  [6] <article class=" MQsxIb xTewfe R7GTQ keNKEd j7vNaf Cc0Z5d EjqUne" jscont ...
##  [7] <article class=" MQsxIb xTewfe tXImLc R7GTQ keNKEd keNKEd  dIehj EjqUne" ...
##  [8] <article class=" MQsxIb xTewfe tXImLc R7GTQ keNKEd keNKEd  dIehj EjqUne" ...
##  [9] <article class=" MQsxIb xTewfe tXImLc R7GTQ keNKEd keNKEd  dIehj EjqUne" ...
## [10] <article class=" MQsxIb xTewfe tXImLc R7GTQ keNKEd keNKEd  dIehj EjqUne" ...
## [11] <article class=" MQsxIb xTewfe R7GTQ keNKEd j7vNaf Cc0Z5d EjqUne" jscont ...
## [12] <article class=" MQsxIb xTewfe tXImLc R7GTQ keNKEd keNKEd  dIehj EjqUne" ...
## [13] <article class=" MQsxIb xTewfe tXImLc R7GTQ keNKEd keNKEd  dIehj EjqUne" ...
## [14] <article class=" MQsxIb xTewfe tXImLc R7GTQ keNKEd keNKEd  dIehj EjqUne" ...
## [15] <article class=" MQsxIb xTewfe tXImLc R7GTQ keNKEd keNKEd  dIehj EjqUne" ...
## [16] <article class=" MQsxIb xTewfe R7GTQ keNKEd j7vNaf Cc0Z5d EjqUne" jscont ...
## [17] <article class=" MQsxIb xTewfe tXImLc R7GTQ keNKEd keNKEd  dIehj EjqUne" ...
## [18] <article class=" MQsxIb xTewfe tXImLc R7GTQ keNKEd keNKEd  dIehj EjqUne" ...
## [19] <article class=" MQsxIb xTewfe tXImLc R7GTQ keNKEd keNKEd  dIehj EjqUne" ...
## [20] <article class=" MQsxIb xTewfe tXImLc R7GTQ keNKEd keNKEd  dIehj EjqUne" ...
## ...
```

With the chunks in hand, we can now scrape each piece of information separately:


{% highlight r %}
times <- article_all %>%
  html_node("time") %>%
  html_text()

vehicles <- article_all %>%
  html_nodes("a.wEwyrc.AVN2gc.uQIVzc.Sksgp") %>%
  html_text()

headlines <- article_all %>%
  html_nodes("a.DY5T1d") %>%
  html_text()
{% endhighlight %}

Let's take a look at these vectors:


{% highlight r %}
# take a look at the first ten
headlines[1:10]
{% endhighlight %}

```text
##  [1] "Judge Orders Government to Fully Reinstate DACA Program"                                            
##  [2] "Federal judge orders restoration of DACA program"                                                   
##  [3] "Federal court restores DACA program, orders DHS to accept new applicants"                           
##  [4] "Judge Orders Trump Administration To Restore DACA As It Existed Under Obama"                        
##  [5] "Federal judge reinstates DACA, orders Homeland Security to quickly accept new applicants"           
##  [6] "Newsom’s stay-home order set to take effect in SoCal this weekend after ICU capacity drops"         
##  [7] "California's Stay-at-Home Orders: What to Know About Newsom's Measures"                             
##  [8] "California's Stay-at-Home Order Explained As Gov. Newsom Puts Severe Regional Restrictions in Place"
##  [9] "Newsom faces backlash for closing playgrounds in new order"                                         
## [10] "Map: California's 5 regions that could fall under stay-at-home order soon"
```


{% highlight r %}
vehicles[1:10]
{% endhighlight %}

```text
##  [1] "The New York Times" "CBS News"           "Fox News"          
##  [4] "NPR"                "Yahoo News"         "KTLA Los Angeles"  
##  [7] "The New York Times" "Newsweek"           "Los Angeles Times" 
## [10] "SF Gate"
```


{% highlight r %}
times[1:10]
{% endhighlight %}

```text
##  [1] "8 hours ago"  "9 hours ago"  "9 hours ago"  "8 hours ago"  "10 hours ago"
##  [6] "3 hours ago"  "20 hours ago" "19 hours ago" "11 hours ago" "11 hours ago"
```


It all looks good!

We can now build our final `tibble`:


{% highlight r %}
tb_news <- tibble(headlines, vehicles, times)

tb_news
{% endhighlight %}

```text
## # A tibble: 47 x 3
##    headlines                                            vehicles       times    
##    <chr>                                                <chr>          <chr>    
##  1 Judge Orders Government to Fully Reinstate DACA Pro… The New York … 8 hours …
##  2 Federal judge orders restoration of DACA program     CBS News       9 hours …
##  3 Federal court restores DACA program, orders DHS to … Fox News       9 hours …
##  4 Judge Orders Trump Administration To Restore DACA A… NPR            8 hours …
##  5 Federal judge reinstates DACA, orders Homeland Secu… Yahoo News     10 hours…
##  6 Newsom’s stay-home order set to take effect in SoCa… KTLA Los Ange… 3 hours …
##  7 California's Stay-at-Home Orders: What to Know Abou… The New York … 20 hours…
##  8 California's Stay-at-Home Order Explained As Gov. N… Newsweek       19 hours…
##  9 Newsom faces backlash for closing playgrounds in ne… Los Angeles T… 11 hours…
## 10 Map: California's 5 regions that could fall under s… SF Gate        11 hours…
## # … with 37 more rows
```

That's all!
