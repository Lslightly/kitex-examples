#!/bin/bash
ROOT=$(pwd)
PROJROOT=$ROOT/../../../
logdir=$PROJROOT/logs/extgen/github.com/kitex-examples
rm -r $logdir
mkdir -p $logdir
cd hello
go build -a -gcflags=all=-m=2 . 2>> $logdir/m2.log
go build -a -gcflags=all=-m=2 -o ./client-bin ./client 2>> $logdir/m2.log
cd $PROJROOT
go run ./cmd/escape_adapter -dir codeql-db/github.com/kitex-examples/ext -src=$ROOT/hello -movedToHeap $logdir/m2.log

