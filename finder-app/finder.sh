#!/bin/sh

# accept only 2 args
if [ $# -ne 2 ]
then
	echo "Error: only 2 arguments allowd"
	exit 1
fi

filesdir=$1
searchstr=$2

if [ ! -d "$filesdir" ]
then
	echo "Error: dir does not exist"
	exit 1
fi

filecount=$( find "$filesdir" -type f |wc -l )
matchcount=$(grep -R "$searchstr" "$filesdir" |wc -l)

echo "The number of files are $filecount and the number of matching lines are $matchcount"

exit 0
