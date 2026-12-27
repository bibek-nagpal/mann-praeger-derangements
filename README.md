# Proof package: Kourovka 15.95 for p = 5

This folder reproduces every computation in the paper "Transitive 5-groups whose derangements have order 5". The mathematics outside the computations is in Sections 2 and 3 of the paper.

## What is being checked

For each prime p, U_p is the group with generators a, g and relators a^(p^2), u^p for each word u in the list `outside`, and d^p for each word d in the list `derived`. Each script first checks that every word in `outside` has g-exponent sum not divisible by p and that every word in `derived` has exponent sum 0 in both generators. Those two facts are all the proof needs about the words. The script then runs the p-quotient algorithm class by class and reports the order, the order of a, and whether [a^p, g] = 1.

- p = 5 (main theorem): the series stops growing at class 12, so every finite 5-quotient of U_5 has order dividing 5^35, and a^5 is central in it.
- p = 2, 3 (known cases, reproved): complete at orders 2^3 and 3^4, with a^p central.
- p = 7 (class at most 10 only): the exponent-7 class 10 quotient has order 7^156, with a^7 central. The algorithm is not run to completion.

## How to run

    sh run_all.sh

Or run one script, for example `gap -q verify_p5.g`. The p = 5 script takes under a minute and the p = 7 script about a minute on a laptop.

## Expected output

    gap verify_p5.g:  class 13: order 5^35, order of a 25, [a^5,g] = 1: true
                      The 5-quotient is complete: every finite 5-quotient has order dividing 5^35.
                      Nilpotency class of the final quotient: 12
    gap verify_p2.g:  complete at 2^3, [a^2,g] = 1
    gap verify_p3.g:  complete at 3^4, [a^3,g] = 1
    gap verify_p7.g:  class 10: order 7^156, order of a 49, [a^7,g] = 1: true

    pq < anupq_p5.in:          Group completed. Lower exponent-5 central class = 12, Order = 5^35
    pq < anupq_p5_central.in:  the same with [a^5,g] added: still 5^35, so the relation already holds
    pq < anupq_p5_a5.in:       the same with a^5 added: 5^34, so a^5 is not trivial
    pq < anupq_p2*.in, anupq_p3*.in: 2^3 and 3^4, unchanged by adding [a^p,g]
    pq < anupq_p7*.in:         class 10 order 7^156, unchanged by adding [a^7,g]

The `logs/` folder holds the output of a run on 24 December 2026 with GAP 4.16.1 and ANUPQ 3.3.1 (standalone `pq`).

## Files

| File | Purpose |
| --- | --- |
| verify_p2.g, verify_p3.g, verify_p5.g, verify_p7.g | GAP scripts, one per prime |
| anupq_p*.in | the same presentations as inputs for the standalone ANUPQ program |
| run_all.sh | runs everything and writes logs to out/ |
| logs/ | reference output |
| SHA256SUMS | checksums of the scripts and inputs |
