all: process_creation output_program simple_program

process_creation: process_creation.c
	gcc process_creation.c -o process_creation

output_program: file1.c file2.c
	gcc file1.c file2.c -o output_program

simple_program: simple_program.c
	gcc simple_program.c -o simple_program

run: all
	./process_creation
	@sleep 1
	./output_program
	./simple_program
	ldd simple_program

clean:
	rm -f process_creation output_program simple_program

.PHONY: all run clean
