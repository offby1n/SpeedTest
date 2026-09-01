# SpeedTest

A Python multi-threaded internet download speed test you run from the command line.

## What it does

- Measures your download speed by running several parallel streams and summing their throughput, getting closer to your true line speed than a single connection can.
- Spreads those streams across several public test servers instead of hammering one, so a single slow or busy server doesn't skew the result.
- Time-boxes the test to a set duration instead of a fixed file size, so it scales to any connection — a fast line and a slow line both finish in about the same time.
- Survives flaky servers: if a stream fails it's dropped rather than crashing the run, you're warned how many failed, and the test only aborts if more than half die.
- Reports total speed in Mbps, the amount of data pulled, and the real elapsed time of the run.
- Validates its arguments, rejecting zero, negative, out-of-range, and non-numeric input with a clean error.

## How it works

- You choose how many parallel threads to run and for how long. Each thread is handed one server from the pool in round-robin order, so the load spreads evenly even when there are more threads than servers.
- Every thread downloads continuously until the timer runs out, counting the bytes it pulls.
- When all threads finish, their byte counts are summed and divided by the actual elapsed time to give one combined download speed. Threads that failed contribute nothing and are reported separately.

## Install

### One-line install (curl)

    curl -sSL https://raw.githubusercontent.com/offby1n/SpeedTest/main/install.sh | bash

### Manual install (clone)

    git clone https://github.com/offby1n/SpeedTest.git
    cd SpeedTest
    bash install.sh

Both install `speedtest` to `~/.local/bin` and add it to your PATH if it isn't already. Open a new terminal afterwards if the installer says to.

## Updating

To update to the newest version, just run the install again — it overwrites your copy with the latest:

    curl -sSL https://raw.githubusercontent.com/offby1n/SpeedTest/main/install.sh | bash

Or, if you cloned the repo, pull the latest and re-run the installer:

    git pull
    bash install.sh

## How to run

    speedtest -t 10 -s 4

Runs a 10-second test with 4 parallel threads. Omit the flags to use the defaults (10 seconds, 4 threads). Run `speedtest -h` for all options.