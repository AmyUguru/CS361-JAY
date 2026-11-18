#!/bin/bash
# Compiles the code and runs ScannerDemo and ParserDemo on every tests/*.jay,
# then compares the outputs with the files in tests/expected/

mkdir -p build/out
javac -d build src/*.java || exit 1

for f in tests/*.jay; do
	name=$(basename "$f" .jay)
	java -cp build ScannerDemo "$f" > "build/out/$name.scanner.txt" 2>&1
	# the "at ..." lines of the exception are removed, the line numbers change
	java -cp build ParserDemo "$f" 2>&1 | grep -v "^	at " > "build/out/$name.parser.txt"
done

for expected in tests/expected/*.txt; do
	name=$(basename "$expected")
	if diff "$expected" "build/out/$name" > /dev/null; then
		echo "PASS $name"
	else
		echo "FAIL $name"
	fi
done
