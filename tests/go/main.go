package main

import "fmt"

func add(a, b int) int {
	return a + b
}

func main() {
	fmt.Println("Go devshell OK: 2 + 2 =", add(2, 2))
}
