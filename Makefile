#!/usr/bin/make -f
# -*- makefile -*-
# ex: set tabstop=4 noexpandtab:
# -*- coding: utf-8 -*
# SPDX-License-Identifier: BSD-3-Clause
# SPDX-FileCopyrightText: 2025 Silicon Laboratories Inc <https://www.silabs.com>

url?=https://www.silabs.com/documents/public/user-guides/INS13114.pdf
src=$(shell basename -- "${url}")
all=${src:=.md}
all+=Manual.pdf

debian_packages?=pipx pandoc texlive-latex-recommended git sudo
sudo?=sudo

help:
	@echo "Usage: make setup all"

setup:
	which pipx
	pipx install 'git+https://github.com/microsoft/markitdown.git@v0.1.2#subdirectory=packages/markitdown'


setup/debian: /etc/debian_version
	${sudo} apt-get install -y ${debian_packages}


all: ${all}

${src}:
	wget ${url}
	sha256sum ${@}

%.pdf.md: %.pdf
	markitdown "$<" > "$@"

%.pdf: %.md
	pandoc -f markdown-implicit_figures -t pdf $< > $@
