#!/bin/bash
#
#
read -p "Enter path for control: " pathcehck
if [ ! -d $pathceck ]
  then
    echo "Error Directory not found"
    exit 1
fi

read -p "Enter path result file: " pathresult
mkdir -p $pathresul
name_file=$pathresult/$(basename $pathcehck)-"md5-sum.txt"

for dir in $pathcehck/*
    do
      if [ -f "$dir" ]
        then
          md5sum "$dir" >> name_file
      fi
    done


