if [[ -z "${NUM+x}" ]]; then
	NUM=10
fi

echo memory_seq_write,memory_seq_read,memory_rand_write,memory_rand_read

for i in $(seq 1 $NUM); do
	>&2 echo Run $i

	>&2 echo Start mem seq write
	MEMORY_SEQ_WRITE=$(sysbench memory run --memory-access-mode=seq --memory-oper=write | grep "Total operations:" | cut -d "(" -f 2 | cut -d " " -f 1)
	>&2 echo End mem seq write

	>&2 echo Start mem seq read
	MEMORY_SEQ_READ=$(sysbench memory run --memory-access-mode=seq --memory-oper=read | grep "Total operations:" | cut -d "(" -f 2 | cut -d " " -f 1)
	>&2 echo End mem seq read

	>&2 echo Start mem rand write
	MEMORY_RAND_WRITE=$(sysbench memory run --memory-access-mode=rnd --memory-oper=write | grep "Total operations:" | cut -d "(" -f 2 | cut -d " " -f 1)
	>&2 echo End mem rand write

	>&2 echo Start mem rand read
	MEMORY_RAND_READ=$(sysbench memory run --memory-access-mode=rnd --memory-oper=read | grep "Total operations:" | cut -d "(" -f 2 | cut -d " " -f 1)
	>&2 echo End mem rand read
	
	echo $MEMORY_SEQ_WRITE,$MEMORY_SEQ_READ,$MEMORY_RAND_WRITE,$MEMORY_RAND_READ
done
