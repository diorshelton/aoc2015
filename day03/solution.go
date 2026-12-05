package main

import (
	"bufio"
	"fmt"
	"log"
	"os"
)

func main() {
	var count int
	file, err := os.Open("input.txt")

	if err != nil {
		log.Fatalf("Failed to open file: %s", err)
	}

	defer file.Close()

	scanner := bufio.NewScanner(file)

	for scanner.Scan() {
		line := scanner.Text()

		count = CountHousesTwo(line)
	}

	if err := scanner.Err(); err != nil {
		log.Fatalf("Error reading file: %s", err)
	}
	fmt.Printf("Count: %v\n", count)

}

type Location struct {
	x int
	y int
}

type Driver struct {
	name     string
	location Location
}

func countHouses(puzzleInput string) int {
	houseLocation := Location{}
	seenHouses := map[Location]struct{}{houseLocation: {}}

	for _, direction := range puzzleInput {
		switch direction {
		case '>':
			houseLocation.x++
		case '<':
			houseLocation.x--
		case '^':
			houseLocation.y++
		case 'v':
			houseLocation.y--
		default:
			continue
		}
		seenHouses[houseLocation] = struct{}{}
	}

	return len(seenHouses)
}

func CountHousesTwo(puzzleInput string) int {
	turn := 0

	santa := Driver{name: "Santa"}
	roboSanta := Driver{name: "RoboSanta"}

	seenHouses := map[Location]struct{}{{}: {}}

	movers := []Driver{santa, roboSanta}

	for _, direction := range puzzleInput {

		mover := &movers[turn%2]

		switch direction {
		case '>':
			mover.location.x++
		case '<':
			mover.location.x--
		case '^':
			mover.location.y++
		case 'v':
			mover.location.y--
		default:
			continue
		}

		seenHouses[mover.location] = struct{}{}

		turn++
	}
	return len(seenHouses)

}
