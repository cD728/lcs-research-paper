#!/bin/bash

if [[ -z "${NUM+x}" ]]; then
	NUM=10
fi

echo getppid,getpgid,fork,execve

for i in $(seq 1 $NUM); do
	>&2 echo Run $i

	>&2 echo Start syscall
	RESULTS=($(./perf bench syscall all | grep ops/sec | cut -d "o" -f 1 | sed 's/[ ,]//g'))
	>&2 echo End syscall


	echo ${RESULTS[0]},${RESULTS[1]},${RESULTS[2]},${RESULTS[3]}
done
