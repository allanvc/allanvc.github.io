---
layout: page
title: software
permalink: /software/
nav: yes
nav_order: 3
---

Below are the main software projects I have been working on.

---

## R packages:  

[1] __jekylldown__: Create, Build and Serve Jekyll Websites from R Markdown and Quarto  
Description: `jekylldown` does for Jekyll what `blogdown` does for Hugo. It creates sites from popular themes (al-folio, Chirpy, Minimal Mistakes, and minima), knits R Markdown and Quarto posts to the Markdown that Jekyll consumes natively, customizes theme colors and fonts from R, and migrates existing `blogdown`/Hugo sites. This website is built with it. [[CRAN]](https://CRAN.R-project.org/package=jekylldown) [[GitHub]](https://www.github.com/allanvc/jekylldown)   
  
  
Examples:  
```r
library(jekylldown)
# create a site with the al-folio theme:
new_site("my-site", theme = "al-folio")
# write a post and preview the site locally:
new_post("My first post", dir = "my-site")
serve_site("my-site")
```
  
---

[2] __treeSS__: Tree-Spatial Scan Statistic for Cluster Detection  
Description: `treeSS` detects clusters that combine spatial and hierarchical structure. It extends Kulldorff's circular spatial scan statistic and the tree-based scan statistic by searching for anomalies across geographic regions and hierarchical tree branches simultaneously. The package ships standalone implementations of both methods and assesses statistical significance through Monte Carlo simulation under Poisson or binomial models, with optional OpenMP parallelization. [[CRAN]](https://CRAN.R-project.org/package=treeSS) [[GitHub]](https://www.github.com/allanvc/treeSS)   
  
  
Examples:  
```r
# scanning for spatial-hierarchical clusters in the built-in London data:
library(treeSS)
data(london_collisions)
data(london_tree)

result <- treespatial_scan(
  london_collisions,
  cases      = cases,
  population = population,
  region_id  = region_id,
  x          = x,
  y          = y,
  node_id    = node_id,
  tree       = london_tree,
  nsim       = 999, seed = 42,
  n_cores    = 4L
)

# extract the top 3 non-overlapping clusters for mapping:
cr <- get_cluster_regions(result, n_clusters = 3, overlap = FALSE)
```
  
---

![](/img/mRpostman.png){: .pkg} <!-- incluida a classe pkg no arquivo theme/hugo-researcher/assets/sass/researcher.css --> 

[3] __mRpostman__: An IMAP Client for R  
Description: `mRpostman` is an easy-to-use IMAP client that provides tools for message searching, selective fetching of message attributes, mailbox management, attachment extraction, and several other IMAP features, paving the way for email data analysis in R.  [[Official website]](https://allanvc.github.io/mRpostman) [[CRAN]](https://CRAN.R-project.org/package=mRpostman) [[GitHub]](https://www.github.com/allanvc/mRpostman)   
  
  
Examples:  
```r
# how to download attachment files of selected messages:
library(mRpostman)
# configure the IMAP connection:
con <- configure_imap(
  url = "imaps://imap.gmail.com",
  username = "user@gmail.com",
  password = rstudioapi::askForPassword() # a Gmail app password
)
# select folder
con$select_folder(name = "INBOX")
# search by date and fetch messages
con$search_on(date_char = "24-Nov-2020") %>%
  con$fetch_attachments()
```
  
---

![](/img/emstreeR.png){: .pkg} <!-- incluida a classe pkg no arquivo theme/hugo-researcher/assets/sass/researcher.css --> 

[4] __emstreeR__: Tools for Fast Computing and Visualizing Euclidean Minimum Spanning Trees  
Description: `emstreeR` is a package for fast and easy computation of Euclidean Minimum Spanning Trees (EMST). It relies on the R interface to _mlpack_, the C++ machine learning library (Curtin et al., 2013)[^2], and works as a wrapper for its Dual-Tree Borůvka algorithm (March, Ram, and Gray, 2010)[^1]. The package also provides functions and an S3 method for plotting Minimum Spanning Trees (MST) in R {base}, {scatterplot3d}, or {ggplot2} style. [[CRAN]](https://CRAN.R-project.org/package=emstreeR) [[GitHub]](https://www.github.com/allanvc/emstreeR)   
  
  
Examples:  
```r
# finding an EMST in 3D data:
# generating artificial data
n = 99
set.seed(1984)
d1 <- matrix(rnorm(n, mean = -2, sd = .5), n/3, 3) # 3d
d2 <- matrix(rnorm(n, mean = 0, sd = .3), n/3, 3)
d3 <- matrix(rnorm(n, mean = 3, sd = .4), n/3, 3)
d <- rbind(d1,d2,d3) # showing a matrix input
# MST:
library(emstreeR)
out <- ComputeMST(d, verbose = FALSE)
# plot:
plotMST3D(out, xlab = "xaxis", col.pts = "orange", col.segts = "red", main = "a simple MST 3D plot")
```

---

[5] __onlineretail__: Online Retail Dataset  
Description: Transactions of a UK-based and registered non-store online retailer between December 1, 2010, and December 9, 2011. The dataset is included in this package with the permission of its donor, Dr. Daqing Chen.[^3] [^4] [[CRAN]](https://CRAN.R-project.org/package=onlineretail) [[GitHub]](https://www.github.com/allanvc/onlineretail)   
  
  
Examples:  
```r
# how to load the data:
library(onlineretail)
data(onlineretail)
```

---  


---


## R packages developed for the Brazilian government:  

[1] __proPNLD__: An R package to forecast the number of students in all Brazilian public schools and grades for the PNLD program  
Description: `proPNLD` produces two-step-ahead (h = 2) forecasts of the number of students in each grade of every Brazilian public school, fitting more than 800,000 Holt-Winters exponential smoothing models. [[GitHub]](https://www.github.com/allanvc/proPNLD)   
  
---  


---

## Other software:

[1] __FisFa__:  Fiscaliza Fatura - contract invoice analysis automation (discontinued)  
Description: FisFa is a software application developed (mostly) in R and Python to automate contract management tasks at Fies, the Brazilian Higher Education Fund. Before FisFa, the Fund staff took more than two weeks to analyze the contract invoices sent by the banks. With FisFa, that time dropped to roughly one minute, and the quality of the analysis improved considerably. FisFa provides several reports about each invoice and flags possible errors in the data. Thanks to the errors it found in the monthly invoices, the Brazilian government saved more than US$50 million between 2015 and 2018.  
Registration: FisFa is registered as a computer program with Brazil's National Institute of Industrial Property (INPI), registration __BR 51 2016 000212 3__.  
Awards: In recognition of these results, the software received two national awards:
  + Standout Project in Contract Management, 4th ANGC Awards (Best Initiative of the Year in Contract Management), Sep. 2018.
  + Award-Winning Practice, one of the three awarded in the category Strengthening Internal Controls in Public Administration, CGU's 4th Good Practices Contest, Dec. 2016.  
  
![FisFa screenshot](/img/fisfa.jpg){: .regimg} <!-- incluida a classe pkg no arquivo theme/hugo-researcher/assets/sass/researcher.css --> 


[^1]: WB.March, P.Ram, AG.Gray (2010). Fast Euclidean minimum spanning tree: algorithm, analysis, and applications. 16th ACM SIGKDD International Conference on Knowledge Discovery and Data Mining, July 25-28, 2010, Washington, DC, USA, [doi:10.1145/1835804.1835882](https://doi.org/10.1145/1835804.1835882).

[^2]: RR.Curtin _et al._ (2013). Mlpack: A scalable C++ machine learning library. Journal of Machine Learning Research, v. 14, 2013.

[^3]: D.Chen, S.Sain, K.Guo (2012), Data mining for the online retail industry: A case study of RFM model-based customer segmentation using data mining, Journal of Database Marketing and Customer Strategy Management, Vol. 19, No. 3, pp. 197-208, 2012 (published online before print: 27 August 2012). [doi:10.1057/dbm.2012.17](https://doi.org/10.1057/dbm.2012.17).

[^4]: Dr. Daqing Chen's ResearchGate [page](https://www.researchgate.net/profile/Daqing_Chen)
