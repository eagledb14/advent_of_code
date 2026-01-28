module a
import math


pub fn run(input []string) {
	// mut grid := map[string]struct{}
	mut grid := []Pair{}

	for line in input {
		split := line.split(",")
		grid << Pair {
			col: split[0].int(),
			row: split[1].int()
		}
	}


	mut biggest := 0

	for p in grid {
		for j in grid {
			h := math.abs(p.row - j.row) + 1
			w := math.abs(p.col - j.col) + 1

			area := h * w

			if biggest < area {
				biggest = area
			}
		}
	}

	println(biggest)

}

struct Pair {
	row int
	col int
}


