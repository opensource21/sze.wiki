#!/bin/bash
CWD=`pwd`
cd `dirname $0`
SCRIPT_DIR=`pwd`
TARGET=$SCRIPT_DIR/tickets.md
echo "# Tickets SZE" > $TARGET
echo "Es gibt folgende zeitlichen Zuordnungen:"  >> $TARGET
echo "" >> $TARGET
echo "- backlog: Alles was irgendwann mal gemacht werden soll"  >> $TARGET
echo "- currentSpring: Alles was aktuell geplant ist"  >> $TARGET
echo "- inProgress: Woran gerade gearbeitet wird."  >> $TARGET
echo "- ready: Alles was fertig ist oder abgelehnt wurde."  >> $TARGET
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
