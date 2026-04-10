package main

import (
	"fmt"
)

func main() {
	var n int
	fmt.Scan(&n)
	count := 0
	for i := 0; i < n; i++ {
		var num int
		fmt.Scan(&num)
		if isDigits(num) {
			fmt.Printf("%d ", num)
			count++
		}
	}
	if count == 0 {
		fmt.Print("не найдено")
	}
	fmt.Println()
}

func isDigits(num int) bool {
	if (num < 10){
		return false
	}
	digit := num % 10
	for num > 0 {
		if num%10 != digit {
			return false
		}
		num /= 10
	}
	return true
}
