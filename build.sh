#!/bin/bash
ROOT=$pwd
cd hello
go build -a .
go build -a -o ./client-bin ./client


