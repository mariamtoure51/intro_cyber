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
  gunzip "$ARCHIVE".gz  # TODO: DECOMPRESS $ARCHIVE USING GZIP
echo "decompressing "$ARCHIVE" with gzip."
# decompresses "$ARCHIVE" with gzip.

elif [[ "$ARCHIVE" == *.xz ]]; then
xz -d "$ARCHIVE".xz    # TODO: DECOMPRESS $ARCHIVE USING XZ
echo "decompressing "$ARCHIVE" with xz."
# decompresses "$ARCHIVE" with xz.

elif [[ "$ARCHIVE" == *.bz2 ]]; then
  bzip2 -d "$ARCHIVE" # TODO: DECOMPRESS $ARCHIVE USING BZIP2
echo "decompressing "$ARCHIVE" with bzip2"
# decompresses "$ARCHIVE" with bzip2.

elif [[ "$ARCHIVE" == *.zip ]]; then
 unzip "$ARCHd2R1412   # TODO: DECOMPRESS $ARCHIVE USING ZIP

elif [[ "$ARCHIVE" == *.tar ]]; then
    # TODO: EXTRACT $ARCHIVE USING TAR WITH DECOMPRESSION

else
    echo "ERROR: invalid archive format: $ARCHIVE"
    exit 1
fi

# TODO: COMPUTE THE MD5SUM HASH OF $FILE AND COMPARE IT TO HASH