#!/bin/bash

export PYNEXO_TIMEOUT_SECONDS=10
cd /fiscal
echo "Launching debugger, select File->Open and choose system/startup.p and Debug->Run"
mpro swstore -debug

