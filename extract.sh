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
    # TODO: DECOMPRESS $ARCHIVE USING GZIP

   gunzip $ARCHIVE
echo "Decompress archive with GZIP"

elif [[ "$ARCHIVE" == *.xz ]]; then
    # TODO: DECOMPRESS $ARCHIVE USING XZ

xz -d $ARCHIVE
echo "Decompress archive with XZ"

elif [[ "$ARCHIVE" == *.bz2 ]]; then
    # TODO: DECOMPRESS $ARCHIVE USING BZIP2

bzip2 -d $ARCHIVE
echo "Decompress ARCHIVE with BZIP2"

elif [[ "$ARCHIVE" == *.zip ]]; then
    # TODO: DECOMPRESS $ARCHIVE USING ZIP

unzip $ARCHIVE
echo "Decompress ARCHIVE with zip"

elif [[ "$ARCHIVE" == *.tar ]]; then
    # TODO: EXTRACT $ARCHIVE USING TAR WITH DECOMPRESSION

tar -xzvf $ARCHIVE
echo "Extract ARCHIVE with tar decompression"

else
    echo "ERROR: invalid archive format: $ARCHIVE"
    exit 1
fi

# TODO: COMPUTE THE MD5SUM HASH OF $FILE AND COMPARE IT TO HASH
md5sum -c $HASH
echo "Compare each file HASH"