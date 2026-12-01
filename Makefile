# SRC and NAME can be overridden to build another source file, e.g. a tailored CV:
#   make build-pdf SRC=output/tailored/acme.md NAME=tailored/acme
SRC ?= index.md
NAME ?= peter_fisher_cv

# Removes built files only; leaves output/tailored/ and .gitkeep alone
clean:
	find ./output -maxdepth 1 -type f ! -name .gitkeep -print -delete

# README.md is an exact copy of index.md (GitHub shows README, GitHub Pages serves index.md)
sync:
	cp index.md README.md

build-pdf:
	pandoc $(SRC) \
		--pdf-engine=lualatex \
		-M 'title-meta=Peter Fisher – CV' \
		-M 'author-meta=Peter Fisher' \
		-V 'mainfont=Liberation Sans' \
		-V 'mainfontfallback=Noto Color Emoji:mode=harf' \
		-V geometry:margin=2cm \
		-V 'header-includes=\AtBeginDocument{\raggedright}' \
		-V 'header-includes=\makeatletter\@itempenalty=10000 \@beginparpenalty=10000 \makeatother\interlinepenalty=10000' \
		-V 'header-includes=\makeatletter\renewcommand\subsubsection{\@startsection{subsubsection}{3}{\z@}{-2ex\@plus -.5ex \@minus -.2ex}{.5ex \@plus .2ex}{\normalfont\normalsize\bfseries}}\makeatother' \
		-V colorlinks=true \
		-V linkcolor=blue  \
		-o ./output/$(NAME).pdf

# reference.docx is pandoc's default Word template with the theme fonts set to Arial
build-docx:
	pandoc $(SRC) \
		--reference-doc=reference.docx \
		-o ./output/$(NAME).docx

build-txt:
	pandoc $(SRC) \
		-o ./output/$(NAME).txt

build-html:
	pandoc $(SRC) \
		-o ./output/$(NAME).html

build: sync clean build-pdf build-docx build-txt build-html

.PHONY: clean sync build-pdf build-docx build-txt build-html build
