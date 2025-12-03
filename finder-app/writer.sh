#!/bin/sh

if [ $# -ne 2 ]
then
	echo "Error: only 2 args allowed"
	exit 1
fi

writefile=$1
writestr=$2

dirpath=$(dirname "$writefile")

mkdir -p "$dirpath"
if [ $? -ne 0 ]
then
	echo "Error: failed to create dir"
	exit 1
fi

echo "$writestr" > "$writefile"
if [ $? -ne 0 ]
then
	echo "Error: could not write file"
	exit 1
fi

exit 0
