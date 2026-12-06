TIME=60
NUM=25

if [[ -z ${1+x} ]]; then
	echo Need argument
	exit
fi

TIME=$TIME NUM=$NUM bash cpu.sh | tee cpu.$1.csv
NUM=$NUM bash memory.sh | tee memory.$1.csv
NUM=$NUM bash fio.sh | tee fio.$1.csv
NUM=$NUM bash syscall.sh | tee syscall.$1.csv
