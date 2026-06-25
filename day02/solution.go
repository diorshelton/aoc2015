package main

import (
	"bufio"
	"fmt"
	"log"
	"os"
	"slices"
	"strconv"
	"strings"
)

func main() {
	file, err := os.Open("day02/input.txt")
	if err != nil {
		fmt.Printf("Error reading file: %v", err)
	}

	defer file.Close()

	scanner := bufio.NewScanner(file)

	var matrix [][]int

	for scanner.Scan() {
		line := scanner.Text()

		stringDimensions := strings.Split(line, string('x'))

		var row []int

		for _, v := range stringDimensions {

			integer, err := strconv.Atoi(v)
			if err != nil {
				fmt.Printf("error converting to int: %v", err)
			}
			row = append(row, integer)
		}
		slices.Sort(row)
		matrix = append(matrix, row)

		err := scanner.Err()
		if err != nil {
			log.Printf("Scan error occurred: %v", err)
		}
	}

	fmt.Printf("total wrapping paper needed: %v\n", totalSqfeetOfPaper(matrix))

	fmt.Printf("total ribbon needed: %v\n", totalFeetOfRibbon(matrix))
}

func returnAreaPlusExtra(prism []int) (int, int) {
	l := prism[0]
	w := prism[1]
	h := prism[2]

	side0 := (l * w)
	side1 := (w * h)
	side2 := (h * l)

	areaFormula := 2*(side0) + 2*(side1) + 2*(side2)

	smallest := min(side0, side1, side2)
	var area int = areaFormula

	return area, smallest
}

func totalFeetOfRibbon(matrix [][]int) int {
	var total int

	for _, slice := range matrix {
		fmt.Printf("current slice: %v\n", slice)
		slices.Sort(slice)
		one := slice[0]
		two := slice[1]
		three := slice[2]

		ribbon := (one + one) + (two + two)
		bow := one * two * three

		total += ribbon + bow
	}

	return total
}

func totalSqfeetOfPaper(matrix [][]int) int {
	var total int

	for _, slice := range matrix {
		area, extra := returnAreaPlusExtra(slice)
		total += area + extra
	}
	return total
}
