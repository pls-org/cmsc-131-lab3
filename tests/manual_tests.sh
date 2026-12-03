#!/usr/bin/env bash
# Simple Git Bash test commands for rengrep (all commented out)

# Build and run all checks
# make clean && make
# ./contract_test
# rm -rf .grep-cache && make check

# Required Week 3 edge files
# ./rengrep cat tests/empty.txt
# ./rengrep -c cat tests/empty.txt
# ./rengrep -n found tests/notrailing.txt
# ./rengrep -n cat tests/repeated.txt

# Added test 1: tests/edges.txt (start/end, short line, blank line, -w, no trailing newline)
# ./rengrep -n -w cat tests/edges.txt
# ./rengrep -n -w "" tests/edges.txt
# diff --strip-trailing-cr <(LC_ALL=C grep -F -n -w "cat" tests/edges.txt) <(./rengrep -n -w "cat" tests/edges.txt)

# Added test 2: tests/animals.txt (non-cat words, case folding, word boundaries)
# ./rengrep -n -i dog tests/animals.txt
# ./rengrep -n -w dog tests/animals.txt
# diff --strip-trailing-cr <(LC_ALL=C grep -F -n -i -w "dog" tests/animals.txt) <(./rengrep -n -i -w "dog" tests/animals.txt)

# Added test 3: tests/logs.txt (non-cat logs, dots, lone dash, literal symbols)
# ./rengrep -n -i -w error tests/logs.txt
# ./rengrep -n "." tests/logs.txt
# ./rengrep -n "-" tests/logs.txt
# ./rengrep -n "a+b" tests/logs.txt
# diff --strip-trailing-cr <(LC_ALL=C grep -F -n -i -w "error" tests/logs.txt) <(./rengrep -n -i -w "error" tests/logs.txt)
