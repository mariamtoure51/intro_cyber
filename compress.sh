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
# TODO: COMPUTE THE MD5SUM HASH OF $FILE and store the output in $HASH


if [[ "$COMPRESSION" == GZIP ]]; then
 gzip "$FILE"   # TODO: COMPRESS $FILE USING GZIP

elif [[ "$COMPRESSION" == XZ ]]; then
  xz "$FILE"  # TODO: COMPRESS $FILE USING XZ

elif [[ "$COMPRESSION" == BZIP2 ]]; then
bzip2 "$FILE"    # TODO: COMPRESS $FILE USING BZIP2

elif [[ "$COMPRESSION" == ZIP ]]; then
 zip   # TODO: COMPRESS $FILE to $ZIP USING ZIP

elif [[ "$COMPRESSION" == TAR ]]; then
    # TODO: COMPRESS $FILE to $ARCHIVE USING TAR

else
    echo "ERROR: invalid compression format: $COMPRESSION"
    exit 1
fi