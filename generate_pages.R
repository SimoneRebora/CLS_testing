library(glue)

all_chapters <- read.csv("data/all_chapters.csv", stringsAsFactors = F)

i <- 2
today <- Sys.Date()

my_chapter <- all_chapters[which(all_chapters$chapter_n == i),]

page_content <- glue("---
page_id: {my_chapter$page_id}
layout: single
title: {my_chapter$title}
permalink: /{my_chapter$page_id}/
sidebar:
  nav: \"docs\"
toc: true
toc_sticky: true
classes: small-text-page
---

*Last update: {today}*

{my_chapter$description}

## Resources

                     
                     
")

cat(page_content)

pagepaste0()