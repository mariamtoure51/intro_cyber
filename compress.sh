#!/bin/bash

# This script takes a file and a compression type as input.
# The compression type must be GZIP, XZ, BZIP2, ZIP, or TAR.
# It computes an MD5 hash of the file, then compresses the file using the requested
# compression type.

FILE=$1
ARCHIVE=$FILE.tar
ZIP=$FILE.zip
HASH=$FILE.md5
COMPRESSION=$2

if [[ ! -f $FILE ]]; then
    echo "ERROR: file does not exist: $FILE"
    exit 1
fi
md5sum "$FILE" > "$HASH"
echo "computing the md5sum of "$FILE and storing it into "$HASH"
# computes the md5sum of "$FILE" and stores the output into "$HASH"


if [[ "$COMPRESSION" == GZIP ]]; then
 gzip "$FILE"   
echo "compressing "$FILE" with gzip."
# compresses "$FILE" with gzip.

elif [[ "$COMPRESSION" == XZ ]]; then
  xz "$FILE" 
echo "compressing "$FILE" with xz"
# compresses "$FILE" with xz.

elif [[ "$COMPRESSION" == BZIP2 ]]; then
bzip2 "$FILE"   
echo "compressing "$FILE" with bzip2."
# compresses "$FILE" with bzip2.

elif [[ "$COMPRESSION" == ZIP ]]; then
 zip "$FILE".zip "$ZIP" 
echo "compressing "$FILE" to "$ZIP" with zip."
# compresses "$FILE" to "$ZIP" with zip.

elif [[ "$COMPRESSION" == TAR ]]; then
 tar -rf "$FILE" "$ARCHIVE"   
else
    echo "ERROR: invalid compression format: $COMPRESSION"
    exit 1
fi
