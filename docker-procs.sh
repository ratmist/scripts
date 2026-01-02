# This script will help you track docker processes without using docker commands.


#!/bin/bash

HOST_IN_PID=$(stat -Lc '%i' /proc/1/ns/pid)

HOST_PROCS=()
DOC_PROCS=()

for pid in /proc/[0-9]*;
do
 pid="${pid##*/}"
 IN_PID=$(stat -Lc '%i' /proc/$pid/ns/pid 2>/dev/null)

 if [[ $IN_PID -ne $HOST_IN_PID ]] 
 then 
   DOC_PROCS+=("$pid") 
 else
   HOST_PROCS+=("$pid")
 fi
done

echo

printf "%38s" " "
ps -o user,pid,%cpu,%mem,vsz,rss,tty,stat,start,time,command | head -n 1
for pid in "${DOC_PROCS[@]}"
do
 echo -n "Process running in the container ---> "
 ps -p "$pid" -o user,pid,%cpu,%mem,vsz,rss,tty,stat,start,time,command --no-headers 2>/dev/null
done

echo

for pid in "${HOST_PROCS[@]}"
do
 printf "%38s" " "
 ps -p "$pid" -o user,pid,%cpu,%mem,vsz,rss,tty,stat,start,time,command --no-headers 2>/dev/null 
done

echo
#!/bin/bash

HOST_IN_PID=$(stat -Lc '%i' /proc/1/ns/pid)

HOST_PROCS=()
DOC_PROCS=()

for pid in /proc/[0-9]*;
do
 pid="${pid##*/}"
 IN_PID=$(stat -Lc '%i' /proc/$pid/ns/pid 2>/dev/null)

 if [[ $IN_PID -ne $HOST_IN_PID ]] 
 then 
   DOC_PROCS+=("$pid") 
 else
   HOST_PROCS+=("$pid")
 fi
done

echo

printf "%38s" " "
ps -o user,pid,%cpu,%mem,vsz,rss,tty,stat,start,time,command | head -n 1
for pid in "${DOC_PROCS[@]}"
do
 echo -n "Process running in the container ---> "
 ps -p "$pid" -o user,pid,%cpu,%mem,vsz,rss,tty,stat,start,time,command --no-headers 2>/dev/null
done

echo

for pid in "${HOST_PROCS[@]}"
do
 printf "%38s" " "
 ps -p "$pid" -o user,pid,%cpu,%mem,vsz,rss,tty,stat,start,time,command --no-headers 2>/dev/null 
done

echo

