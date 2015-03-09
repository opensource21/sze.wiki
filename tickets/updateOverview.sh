#!/bin/bash
CWD=`pwd`
cd `dirname $0`
SCRIPT_DIR=`pwd`
TARGET=$SCRIPT_DIR/tickets.md
echo "# Tickets SZE" > $TARGET
for verz in backlog currentSprint inProgress ready; do
  echo >> $TARGET
  echo "## $verz" >> $TARGET
  pwd
  cd $verz;
  for ticket in *.md; do
    TITLE=`head -n 1 $ticket | cut -c 3-`
    LINK=`basename $ticket .md` 
    echo " * [$TITLE]($LINK)" >> $TARGET
  done
  cd ..
done
cd $CWD
