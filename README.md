# CS361-JAY
Hw
https://docs.google.com/document/d/1Ir1kWg0Q7Fd5n5GMXqa3fwnvxpo6qg7JqhqMYVTN1_Y/edit?usp=sharing

## Scanner and Parser of JAY

Token.java and Program.java are the given files, we did not change them.

### How to run
```
javac -d build src/*.java
java -cp build ScannerDemo tests/prog1.jay
java -cp build ParserDemo tests/prog1.jay
./run_tests.sh
```
run_tests.sh runs both demos on every file in tests/ and compares with tests/expected/.

### What was completed
- TokenStream.java: isKeyword, isSeparator, isOperator, isDigit, the separators, skipping the comments and the 2 character operators (<= >= == != && ||). A single & or | is of type Other.
- ScannerDemo.java: prints the tokens of the file.
- ConcreteSyntax.java: program(), statement(), assignment(), the loops in conjunction, relation, addition and term, ifStatement() with the optional else and whileStatement(). The KAY parts (bool, :=, <>, main {) were changed to JAY.
- ParserDemo.java: prints p.display(). Updated .gitignore

### Tests
tests/ has prog1, the programs from the two test documents (scanner and parser) and some more: nested if/else, precedence, boolean expressions, relations, comments and programs with errors (missing ;, missing separator, if {, 3a).
The expected outputs were checked by hand.
Boolean and arithmetic test cases were added along with lexical and syntax error test cases.

### Question
The example of the handout prints <i, integer> but we print <i, int> because the type is built from the token value and Program.java can not be modified.
