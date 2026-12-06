# LCS Research Paper

 This repository contains the files needed to run the benchmark

 - bench.sh - this files runs all other benchmarks and writes their output into files.
 - cpu.sh - this file runs the CPU benchmark
 - memory.sh - this file runs the memory benchmark
 - fio.sh - this file runs the disk benchmark
 - syscall.sh - this file runs the syscall benchmark
 - fio.job - this file is used to define the parameters for the disk benchmark
 - Dockerfile - this file is used to run the benchmark in a container
 - vm_config.json - this file is the configuration used for firecracker
 - run_firecracker.sh - this file is the helper script used to start the firecracker vm with the network interfaces needed
