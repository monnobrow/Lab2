import java.util.Scanner;

public class Main { 
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        System.out.print("Введите строку: ");
        String s = scanner.nextLine(); 
        String result = compressString(s);
        System.out.println("Результат: " + result);
        scanner.close();
    }

    public static String compressString(String s) {
        StringBuilder resultat = new StringBuilder();
        int count = 1;
        for (int i = 1; i < s.length(); i++) {
            if (s.charAt(i) == s.charAt(i - 1)) {
                count++;
            } else {
                resultat.append(s.charAt(i - 1));
                resultat.append(count);
                count = 1;
            }
        }
        resultat.append(s.charAt(s.length() - 1));
        resultat.append(count);
        String compressed = resultat.toString();
        if (compressed.length() >= s.length()) {
            return s;
        }
        return compressed;
    }
}
