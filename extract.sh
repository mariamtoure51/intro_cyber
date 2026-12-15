#!/bin/bash

# This script takes an archive or compressed file and a hash file as input.
# It decompresses/extracts the archive based on its extension. 
# It then hashes the extracted file and checks whether the result equals the hash file.

ARCHIVE=$1
FILE="${ARCHIVE%.*}"
HASH=$2

if [[ ! -f $ARCHIVE ]]; then
    echo "ERROR: archive does not exist: $ARCHIVE"
    exit 1
fi

if [[ ! -f $HASH ]]; then
    echo "ERROR: hash does not exist: $HASH"
    exit 1
fi

if [[ "$ARCHIVE" == *.gz ]]; then
  gunzip "$ARCHIVE".gz  
echo "decompressing "$ARCHIVE" with gzip."
# decompresses "$ARCHIVE" with gzip.

elif [[ "$ARCHIVE" == *.xz ]]; then
xz -d "$ARCHIVE".xz    
echo "decompressing "$ARCHIVE" with xz."
# decompresses "$ARCHIVE" with xz.

elif [[ "$ARCHIVE" == *.bz2 ]]; then
  bzip2 -d "$ARCHIVE"
echo "decompressing "$ARCHIVE" with bzip2"
# decompresses "$ARCHIVE" with bzip2.

elif [[ "$ARCHIVE" == *.zip ]]; then
 unzip $ARCHIVE  
echo "decompressed $ARCHIVE with zip."
# decompresses $ARCHIVE with zip

elif [[ "$ARCHIVE" == *.tar ]]; then
tar -xzvf $ARCHIVE   
echo "extracting $ARCHIVE with tar decompression..."
echo "done"
# extracts $ARCHIVE using tar with decompression.
else
    echo "ERROR: invalid archive format: $ARCHIVE"
    exit 1
fi

md5sum $FILE > $HASH 
echo "computing md5sum hash of $FILE and comparting it to $HASH..."
echo "done"
# computes the md5sum hash of $FILE and compares it to $HASH