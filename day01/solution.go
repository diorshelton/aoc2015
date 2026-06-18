package main

import (
	"bufio"
	"fmt"
	"log"
	"os"
)

func main() {
	scanner := bufio.NewScanner(os.Stdin)

	floor := 0
	for scanner.Scan() {
		line := scanner.Bytes()
		for index, char := range line {
			if char == '(' {
				floor++
			}
			if char == ')' {
				floor--
			}

			if floor == -1 {
				position := index + 1
				fmt.Printf("Santa is in the basement, positions is: %v\n", position)
			}
		}
	}
	fmt.Println(floor)

	if err := scanner.Err(); err != nil {
		log.Fatal(err)
	}
}
