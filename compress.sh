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
# TODO: COMPUTE THE MD5SUM HASH OF $FILE and store the output in $HASH

    md5sum $FILE > $HASH
 echo " HASH of FILE is in the output of HASH"

if [[ "$COMPRESSION" == GZIP ]]; then
    # TODO: COMPRESS $FILE USING GZIP

    gzip $FILE
echo "Compress FILE with GZIP"

elif [[ "$COMPRESSION" == XZ ]]; then
    # TODO: COMPRESS $FILE USING XZ

    xz $FILE
echo "Compress FILE with xz"

elif [[ "$COMPRESSION" == BZIP2 ]]; then
    # TODO: COMPRESS $FILE USING BZIP2

    bzip2 $FILE
echo "Compress FILE with bzip2"

elif [[ "$COMPRESSION" == ZIP ]]; then
    # TODO: COMPRESS $FILE to $ZIP USING ZIP

     zip $ZIP $FILE
echo "Compress FILE to zip with zip"

elif [[ "$COMPRESSION" == TAR ]]; then
    # TODO: COMPRESS $FILE to $ARCHIVE USING TAR

    tar -czvf $ARCHIVE $FILE 
echo "Compress FILE to archive with tar"

else
    echo "ERROR: invalid compression format: $COMPRESSION"
    exit 1
fi