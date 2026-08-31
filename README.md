# SpeedTest

A Python multi-threaded internet download speed test you run from the command line.

## What it does

- Measures your download speed by running several parallel streams and summing their throughput, getting closer to your true line speed than a single connection can.
- Time-boxes the test to a set duration instead of a fixed file size, so it scales to any connection — a fast line and a slow line both finish in about the same time.
- Reports total speed in Mbps and the amount of data pulled during the run.
- Validates the duration argument, rejecting zero, negative, and non-numeric input with a clean error.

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

    speedtest -t 10

Runs a 10-second test. Omit `-t` to use the default of 10 seconds. Run `speedtest -h` for options.