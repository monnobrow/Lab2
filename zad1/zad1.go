package main

import (
	"bufio" // строка с проблеом
	"fmt"  
	"os" // клава доступ
	"strconv" // число в строчку 
)
 // сканер, чтобы читать строчку целиком
func main() {
	scanner := bufio.NewScanner(os.Stdin)
	fmt.Print("Введите строку: ")
	scanner.Scan()
	s := scanner.Text()
	resultat := compressString(s)
	fmt.Println("Результат:", resultat)
}

func compressString(s string) string {
	if len(s) == 0 {
		return s
	}
	rezultat := ""
	count := 1
	for i := 1; i < len(s); i++ {
		if s[i] == s[i-1] {
			count++
		} else {
			rezultat += string(s[i-1])
			rezultat += strconv.Itoa(count)
			count = 1
		}
	}
	rezultat += string(s[len(s)-1])
	rezultat += strconv.Itoa(count)
	if len(rezultat) >= len(s) {
		return s
	}

	return rezultat
}

