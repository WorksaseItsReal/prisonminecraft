#!/bin/sh
JAR_FILE=$(find ./ -maxdepth 1 -name \*.jar)

while true; do
  java \
    -Xms2048M \
    -Xmx4092M \
    -XX:+UseConcMarkSweepGC \
	-XX:+UseParNewGC \
	-XX:+CMSIncrementalPacing \
	-XX:ParallelGCThreads=2 \
	-XX:+AggressiveOpts \
    -jar $JAR_FILE \
  sleep 5
done
