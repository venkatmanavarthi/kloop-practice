#!/bin/bash
# Run every night by the scheduler, which starts it with a nearly empty environment.
set -e
shopctl backup
