module a


pub fn run(input [][]string) {
	adjacent := [Dir{0, 1},
	Dir{1,1},
	Dir{1,0},
	Dir{1,-1},
	Dir{-1,0},
	Dir{-1,-1},
	Dir{0,-1},
	Dir{-1,1},
	]

	mut valid := 0

	for i, line in input {
		for j, point in line {
			mut touch := 0
			if point != "@" {continue}

			for dir in adjacent {
				new_spot := input[i + dir.x] or {continue}[j + dir.y] or {continue}
				if new_spot == "@" {
					touch += 1
				}
			}

			if touch < 4 {
				valid += 1
			}
		}
	}

	println(valid)
}

struct Dir {
	x int
	y int
}
