public class ParserDemo {

	public static void main(String[] args) {

		// default file, another one can be given as argument
		String file1 = "tests/prog1.jay";
		if (args.length > 0)
			file1 = args[0];
		TokenStream tStream = new TokenStream(file1);

		ConcreteSyntax cSyntax = new ConcreteSyntax(tStream);
		Program p = cSyntax.program();
		System.out.println(p.display());

	}

}
