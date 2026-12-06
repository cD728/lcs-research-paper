if [[ -z "${TIME+x}" ]]; then
	TIME=60
fi

if [[ -z "${THREADS+x}" ]]; then
	THREADS=5
fi

if [[ -z "${NUM+x}" ]]; then
	NUM=10
fi

echo single_thread,multiple_thread

for i in $(seq 1 $NUM); do
	>&2 echo Run $i

	>&2 echo Start single thread
	SINGLE_THREAD=$(sysbench cpu run --time=$TIME | grep "events per second" | cut -d ":" -f 2 | sed 's/ //g')
	>&2 echo End single thread

	>&2 echo Start multiple thread
	MULTIPLE_THREAD=$(sysbench cpu run --threads=$THREADS --time=$TIME | grep "events per second" | cut -d ":" -f 2 | sed 's/ //g')
	>&2 echo End multiple thread

	echo $SINGLE_THREAD,$MULTIPLE_THREAD
done
