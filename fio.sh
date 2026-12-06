if [[ -z "${NUM+x}" ]]; then
	NUM=10
fi

echo seq_wr_iops,seq_wr_bw,seq_wr_bw_unit,seq_rd_iops,seq_rd_bw,seq_rd_bw_unit,rnd_wr_iops,rnd_wr_bw,rnd_wr_bw_unit,rnd_rd_iops,rnd_rd_bw,rnd_rd_bw_unit,

# fio fio.job --section=sequential-write | grep "bw (" | cut -d "," -f 4 | cut -d "=" -f 2
# fio fio.job --section=sequential-write | grep "bw (" | cut -d "(" -f 2 | cut -d ")" -f 1 | sed "s/ //g"
# fio fio.job --section=sequential-write | grep "iops" | cut -d "," -f 3 | cut -d "=" -f 2

for i in $(seq 1 $NUM); do
	>&2 echo Run $i

	>&2 echo Start seq wr
	seq_wr=($(fio fio.job --section=sequential-write | grep 'bw (\|iops'))
	seq_wr_bw_unit=$(echo ${seq_wr[2]} | cut -d "/" -f 1)
	seq_wr_bw=$(echo ${seq_wr[@]} | cut -d "=" -f 5 | cut -d "," -f 1)
	seq_wr_iops=$(echo ${seq_wr[@]} | cut -d "=" -f 10 | cut -d "," -f 1)
	>&2 echo End seq wr

	>&2 echo Start seq rd
	seq_rd=($(fio fio.job --section=sequential-read | grep 'bw (\|iops'))
	seq_rd_bw_unit=$(echo ${seq_rd[2]} | cut -d "/" -f 1)
	seq_rd_bw=$(echo ${seq_rd[@]} | cut -d "=" -f 5 | cut -d "," -f 1)
	seq_rd_iops=$(echo ${seq_rd[@]} | cut -d "=" -f 10 | cut -d "," -f 1)
	>&2 echo End seq wr

	>&2 echo Start rnd wr
	rnd_wr=($(fio fio.job --section=random-write | grep 'bw (\|iops'))
	rnd_wr_bw_unit=$(echo ${rnd_wr[2]} | cut -d "/" -f 1)
	rnd_wr_bw=$(echo ${rnd_wr[@]} | cut -d "=" -f 5 | cut -d "," -f 1)
	rnd_wr_iops=$(echo ${rnd_wr[@]} | cut -d "=" -f 10 | cut -d "," -f 1)
	>&2 echo End seq wr

	>&2 echo Start rnd rd
	rnd_rd=($(fio fio.job --section=random-read | grep 'bw (\|iops'))
	rnd_rd_bw_unit=$(echo ${rnd_rd[2]} | cut -d "/" -f 1)
	rnd_rd_bw=$(echo ${rnd_rd[@]} | cut -d "=" -f 5 | cut -d "," -f 1)
	rnd_rd_iops=$(echo ${rnd_rd[@]} | cut -d "=" -f 10 | cut -d "," -f 1)
	>&2 echo End seq wr

	# echo ${seq_wr[@]}
	# echo ${seq_rd[@]}
	# echo ${rnd_wr[@]}
	# echo ${rnd_rd[@]}

	echo $seq_wr_iops,$seq_wr_bw,$seq_wr_bw_unit,$seq_rd_iops,$seq_rd_bw,$seq_rd_bw_unit,$rnd_wr_iops,$rnd_wr_bw,$rnd_wr_bw_unit,$rnd_rd_iops,$rnd_rd_bw,$rnd_rd_bw_unit
done
