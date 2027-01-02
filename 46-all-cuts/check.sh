#!/bin/sh
set -eu
lean --version
lean -o Entries.olean Entries.lean
python3 -I independent.py
python3 -I input/verify_all_cuts.py
