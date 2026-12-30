---
layout: post
title: 'COBRA: a new exact algorithm for Euclidean minimum spanning trees'
date: '2026-12-29'
author: Allan Quadros
tags:
- COBRA
- Minimum Spanning Trees
- algorithms
- computational statistics
categories: Statistics
---

## COBRA: a new exact algorithm for Euclidean minimum spanning trees

The preprint of my new paper with André Cançado, who was my undergraduate thesis advisor at the University of Brasília, is now on arXiv:

> Quadros, A. V. C., & Cançado, A. L. F. (2026). COBRA: Certificate-Oriented Borůvka Algorithm for Exact Euclidean Minimum Spanning Trees from Nearest-Neighbor Lists. *arXiv:2612.43633*. [https://arxiv.org/abs/2612.43633](https://arxiv.org/abs/2612.43633){:target="_blank"}

### The problem

Take a set of points and connect all of them using the smallest possible total length of edges. The result is the Euclidean minimum spanning tree (EMST), which is behind single-linkage clustering and closely related to density-based methods such as HDBSCAN. I have been interested in this problem since 2018, when I released [emstreeR]({{ site.baseurl }}/blog/2018/new-package-emstreer/), my first R package.

Many of the fast exact codes are based on Borůvka's algorithm. It works in rounds: every group of connected points looks for its nearest point outside the group, the groups merge, and the process repeats until only one group is left. The expensive part is the search, because each round goes back to a spatial index to find those nearest points again.

### The idea

Groups only merge; they never split. So, if in one round we learn that a point has no neighbor from another group within a certain distance, that is still true in every later round. COBRA stores this information and uses it as a *certificate*: as long as the certificate shows that a point cannot improve on an edge its group has already found, the point is skipped and no search is needed.

The first certificates come almost for free, from a list of the nearest neighbors of each point that is computed only once. The same reasoning also applies to whole blocks of points in the index, which can be settled with a single comparison or a single search. The tree is still exact, not an approximation, and the paper proves it, including the case of tied distances.

### The results

We ran COBRA on 16 data sets of 100,000 to one million points, in 2, 3, and 10 dimensions, with 1 to 20 threads on one computer. It was faster than every other exact code we tested, on every data set and with every number of threads:

|Dimensions|Time of the fastest other code, relative to COBRA|
|----------|-------------------------------------------------|
|2 and 3|1.22 to 3.22 times as long|
|10|1.95 to 9.37 times as long|
{: .table}

The certificates explain much of this: in every data set, at least 72% of the points never started a search.

### What comes next

A C/C++ library with R and Python interfaces is on the way. I will announce it here when it is ready.

* Preprint: [https://arxiv.org/abs/2612.43633](https://arxiv.org/abs/2612.43633){:target="_blank"}
* Zenodo: [https://doi.org/10.5281/zenodo.25729645](https://doi.org/10.5281/zenodo.25729645){:target="_blank"}
