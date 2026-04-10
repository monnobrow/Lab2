fun main() {
    print("Введите строку: ")
    val s = readln()
    val letters = extractLetters(s)
    
    println(if (letters.size == 26) "Yes" else "No")
}

fun extractLetters(s: String): Set<Char> {
    return s.filter { it in 'a'..'z' }.toSet()
}