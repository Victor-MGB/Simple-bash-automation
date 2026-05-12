#!/bin/bash

echo "running all automation tasks"

sudo ./clean_logs.hs
./backup.sh
sudo ./update.sh

echo 