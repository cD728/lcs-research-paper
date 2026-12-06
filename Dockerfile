FROM ubuntu:24.04

WORKDIR /app
COPY *.sh .
COPY perf .
COPY fio.job .

RUN apt-get update && apt-get install -y fio sysbench libelf-dev libdebuginfod-dev libslang2-dev libbabeltrace2-dev libbabeltrace1 libtraceevent-dev
