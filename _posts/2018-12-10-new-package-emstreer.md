---
layout: post
title: Announcing the new 'emstreeR' package
date: '2018-12-10'
author: Allan Quadros
tags:
- emstreeR
- Minimum Spanning Trees
- mlpack
categories: R
---

## Announcing the new 'emstreeR' package

*Updated in December 2026: the map no longer depends on the Google geocoding API or on the Stamen map tiles, so anyone can run the example.*

---

I am proud to announce **emstreeR** - my first __R__ package available on CRAN.

**emstreeR** is a package for the fast and easy computation of Euclidean Minimum Spanning Trees (EMST). It is a wrapper for the Dual-Tree Borůvka algorithm (March, Ram, and Gray, 2010)[^1] implemented in 'mlpack', the C++ machine learning library (Curtin et al., 2013)[^2]. The first versions reached 'mlpack' through RcppMLPACK; the current ones use the {mlpack} R package. With `emstreeR`, R users have access to the C++ fast EMST algorithm without having to deal with the integration between R and C++. The package also provides functions and an S3 method for plotting the Minimum Spanning Trees (MST) in {base}, {scatterplot3d}, or {ggplot2} style.

Working with `emstreeR` is easy because you only have to pass a matrix or data frame of points to the main function, `ComputeMST()`.

---

But, before we begin, what exactly is a Minimum Spanning Tree?

I will try to explain that without bringing any concept from graph theory into the discussion.

Imagine you have to connect a group of South American cities with pipelines in order to distribute the natural gas extracted from an offshore platform on the coast of Rio de Janeiro. To optimize your operations, you need to know the most efficient route, i.e. the route that connects all the cities with the minimum possible total distance. That optimal route among the cities is a Minimum Spanning Tree. The MST problem is therefore, in essence, an optimization problem.

The distance between two points can be calculated using various methods, such as Manhattan, Euclidean, Minkowski, etc. This package uses Euclidean distances. Hence the name Euclidean Minimum Spanning Trees.

So, let's reproduce this example. For simplicity, we treat longitude and latitude as plane coordinates.

First, we need the coordinates of the cities. To keep the example self-contained, I typed in their longitudes and latitudes.


{% highlight r %}
## cities and their coordinates:
df_location <- data.frame(
  location = c("Passo Fundo, Brazil", "Buenos Aires, Argentina",
               "Asunción, Paraguay", "Campinas, Brazil",
               "Cubatão, Brazil", "Mendoza, Argentina",
               "Corrientes, Argentina", "Porto Velho, Brazil",
               "Manaus, Brazil", "Santa Cruz de la Sierra, Bolivia",
               "Belo Horizonte, Brazil", "Brasília, Brazil",
               "Rio de Janeiro, Brazil", "Campo Grande, Brazil",
               "Recife, Brazil"),
  lon = c(-52.42, -58.37, -57.63, -47.08, -46.42, -68.83, -58.81, -63.91,
          -60.02, -63.21, -43.94, -47.91, -43.20, -54.63, -34.92),
  lat = c(-28.25, -34.61, -25.30, -22.91, -23.89, -32.89, -27.49, -8.76,
          -3.12, -17.77, -19.92, -15.78, -22.91, -20.45, -8.08)
)
{% endhighlight %}

Let's plot the map, so we can have an initial idea of what we are dealing with. The country borders come from the {maps} package.


{% highlight r %}
library(ggplot2)

## base map of South America:
base_map <- ggplot() +
  geom_polygon(data = map_data("world"),
               aes(x = long, y = lat, group = group),
               fill = "grey95", colour = "grey70") +
  coord_quickmap(xlim = c(-80, -30), ylim = c(-40, 5)) +
  labs(x = "Longitude", y = "Latitude")

base_map +
  geom_point(data = df_location, aes(x = lon, y = lat), size = 2)
{% endhighlight %}

<div class="figure" style="text-align: center">
<img src="{{ site.baseurl }}/assets/img/posts/2018-12-10-new-package-emstreer/cities-map-1.png" alt="The 15 cities."  />
<p class="caption">The 15 cities.</p>
</div>

This is where `emstreeR` comes in handy. We pass the coordinate columns to `ComputeMST()`, and it calculates the minimum route connecting all the points, i.e. the Euclidean Minimum Spanning Tree.



{% highlight r %}
## MST:
library(emstreeR)
out <- ComputeMST(df_location[, c("lon", "lat")], verbose = FALSE)

out
{% endhighlight %}



{% highlight text %}
##       lon    lat from to  distance
## 1  -52.42 -28.25    4  5  1.181524
## 2  -58.37 -34.61    3  7  2.487670
## 3  -57.63 -25.30   11 13  3.080211
## 4  -47.08 -22.91    5 13  3.365828
## 5  -46.42 -23.89    3 14  5.702850
## 6  -68.83 -32.89   11 12  5.735896
## 7  -58.81 -27.49    1  3  5.987203
## 8  -63.91  -8.76    8  9  6.851401
## 9  -60.02  -3.12    2  7  7.133583
## 10 -63.21 -17.77    1  5  7.416846
## 11 -43.94 -19.92   10 14  8.988815
## 12 -47.91 -15.78    8 10  9.037151
## 13 -43.20 -22.91    2  6 10.600472
## 14 -54.63 -20.45   11 15 14.884421
## 15 -34.92  -8.08    1  1  0.000000
{% endhighlight %}

As a result, we have a data frame containing our original data and three more columns: `from`, `to`, and `distance`. This information is the Minimum Spanning Tree and will be used for plotting.

Setting `verbose = FALSE` silences the log of the algorithm.

To better visualize the result, we plot the map again, now with `stat_MST()`, the {ggplot2} extension provided by `emstreeR`.


{% highlight r %}
## the same base map, now with the MST:
base_map +
  stat_MST(data = out,
           aes(x = lon, y = lat, from = from, to = to),
           colour = "red", linetype = 2) +
  geom_point(data = out, aes(x = lon, y = lat), size = 3)
{% endhighlight %}

<div class="figure" style="text-align: center">
<img src="{{ site.baseurl }}/assets/img/posts/2018-12-10-new-package-emstreer/mst-map-1.png" alt="The minimum spanning tree of the 15 cities."  />
<p class="caption">The minimum spanning tree of the 15 cities.</p>
</div>

Once you have the information about the minimum route, it is easy to see that you will have to install gas distribution hubs in the cities with more than two links, such as Asunción, Cubatão, and Belo Horizonte. Based on that information, on other criteria such as connectivity, or by cutting the longest edge, you can also define separate regions of operation. What I mean by this is that you can also use Minimum Spanning Trees in clustering problems. Nonetheless, let's save that topic for another post.

Below are other things you can do with `emstreeR`.

The package provides an S3 method for the {base} function `plot()`, which makes simple 2D plots easy.


{% highlight r %}
## artificial data for 2D plots:
set.seed(1984)
n <- 15
c1 <- data.frame(x = rnorm(n,-0.2, sd=0.2), y = rnorm(n,-2,sd=0.2))
c2 <- data.frame(x = rnorm(n,-1.1, sd=0.15), y = rnorm(n,-2,sd=0.3)) 
d <- rbind(c1, c2)
d <- as.data.frame(d)
  
## MST:
#library(emstreeR)
out <- ComputeMST(d, verbose = FALSE)  
{% endhighlight %}


{% highlight r %}
## simple 2D plot:
plot(out, col.pts = "red", col.segts = "blue")
{% endhighlight %}

![plot of chunk unnamed-chunk-4]({{ site.baseurl }}/assets/img/posts/2018-12-10-new-package-emstreer/unnamed-chunk-4-1.png)

The `stat_MST()` extension does the same in {ggplot2}, as we saw before.


{% highlight r %}
## 2D plot with ggplot2:
ggplot(data = out, aes(x = x, y = y, from = from, to = to))+ 
  geom_point()+ 
  stat_MST(colour="red")
{% endhighlight %}

![plot of chunk unnamed-chunk-5]({{ site.baseurl }}/assets/img/posts/2018-12-10-new-package-emstreer/unnamed-chunk-5-1.png)

If you want something fancier, you can use the `geom = "curve"` argument:


{% highlight r %}
## 2D plot with ggplot2 and curved edges:
ggplot(data = out, aes(x = x, y = y, from=from, to=to))+ 
  geom_point()+ 
  stat_MST(geom="curve")
{% endhighlight %}

![plot of chunk unnamed-chunk-6]({{ site.baseurl }}/assets/img/posts/2018-12-10-new-package-emstreer/unnamed-chunk-6-1.png)

You can also make 3D MST plots with `emstreeR`. It provides a wrapper for plotting 3D scatter plots, using the {scatterplot3d} package.

Let's create 3D artificial data and compute the MST.


{% highlight r %}
## artificial data for 3D plots:
n = 99
set.seed(1984)
d1<-matrix(rnorm(n,mean=-2,sd=.5), n/3, 3) # 3d
d2<-matrix(rnorm(n,mean=0,sd=.3), n/3, 3)
d3<-matrix(rnorm(n,mean=3,sd=.4), n/3, 3)
d<-rbind(d1,d2,d3) # just to show a matrix input
  
## MST:
library(emstreeR)
out <- ComputeMST(d, verbose = FALSE)
{% endhighlight %}

We can do a simple 3D plot using the function `plotMST3D()`.


{% highlight r %}
## simple 3D plot:
plotMST3D(out, xlab = "xaxis", main="A simple MST 3D plot")
{% endhighlight %}

![plot of chunk unnamed-chunk-8]({{ site.baseurl }}/assets/img/posts/2018-12-10-new-package-emstreer/unnamed-chunk-8-1.png)

If you like fancier plots, you can also make an interactive 3D MST plot with {plotly}. Run the code below in your R session to rotate and zoom it:


{% highlight r %}
# some adjustments needed
ord_id <- Reduce(rbind, rbind(t(out[, c("from", "to")]), NA))
ord_data <- out[ord_id, c("V1", "V2", "V3")]

library(dplyr) # we will use pipes
library(plotly)

plot_ly(showlegend = TRUE) %>%
  add_markers(data=ord_data, x = ~V1, y = ~V2, z = ~V3,
              marker=list(opacity=0.5, size=2.5), name="points") %>%
  add_paths(data=ord_data, x = ~V1, y = ~V2, z = ~V3,
            color = I("red"), name="edges")
{% endhighlight %}

That's all!

* CRAN version: [https://cran.r-project.org/package=emstreeR](https://cran.r-project.org/package=emstreeR){:target="_blank"}
* Dev version: [https://github.com/allanvc/emstreeR](https://github.com/allanvc/emstreeR){:target="_blank"}

[^1]: March, W. B., Ram, P., and Gray, A. G. (2010). Fast Euclidean minimum spanning tree: algorithm, analysis, and applications. *Proceedings of the 16th ACM SIGKDD International Conference on Knowledge Discovery and Data Mining*, Washington, DC, USA. [doi:10.1145/1835804.1835882](https://doi.org/10.1145/1835804.1835882){:target="_blank"}

[^2]: Curtin, R. R., et al. (2013). MLPACK: A scalable C++ machine learning library. *Journal of Machine Learning Research*, 14, 801-805.
