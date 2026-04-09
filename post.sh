#!/bin/bash

set -e

export LC_ALL=C

sort -m *.sorted > allWords.sorted

uniq -c allWords.sorted | sort -nr > countsOfWords
