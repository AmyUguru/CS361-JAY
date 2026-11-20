
/**
 * @author scharffc
 * 
 */
public class ScannerDemo {

	// default file, another one can be given as argument
	private static String file1 = "tests/prog1.jay";
	private static int counter = 1;

	public static void main(String args[]) {
		if (args.length > 0)
			file1 = args[0];
		TokenStream ts = new TokenStream(file1);
		System.out.println(file1);
		while (!ts.isEndofFile()) {
			Token tk = ts.nextToken();
			// the last token is empty when the file ends with spaces or a comment
			if (tk.getValue().equals(""))
				break;
			System.out.println("Token " + counter++ + " - Type: " + tk.getType() + " - Value: " + tk.getValue());
		}
	}
}
