# Benchmark of the SandhillSkipper VM without JVM overhead.
#   make            # compile the S2 programs and run the benchmark
#   make CFLAGS=-O0 # compare with other optimization levels
JAR    ?= ../target/selectscript-0.2.0-SNAPSHOT-standalone.jar
VM     ?= ../SandhillSkipper
CFLAGS ?= -O2
PROGS   = fib loop select ack

.PHONY: run clean

run: bench
	./bench 5

%.inc: %.S2
	java -jar $(JAR) -b $< 2>/dev/null > $@

bench: bench.c $(PROGS:=.inc) $(wildcard $(VM)/*.c $(VM)/dynamiC/*.c)
	$(CC) $(CFLAGS) -I$(VM) -I$(VM)/dynamiC -I. bench.c $(VM)/vm*.c $(VM)/dynamiC/*.c -o $@

clean:
	rm -f bench *.inc
