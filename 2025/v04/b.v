module b

pub fn run(mut input [][]string) {
	adjacent := [Dir{0, 1},
	Dir{1,1},
	Dir{1,0},
	Dir{1,-1},
	Dir{-1,0},
	Dir{-1,-1},
	Dir{0,-1},
	Dir{-1,1},
	]

	mut total_valid := 0


	mut valid := -1
	for valid != 0 {
		valid = 0

		for i, line in input {
			for j, point in line {
				mut touch := 0
				if point != "@" {continue}

				for dir in adjacent {
					new_spot := input[i + dir.x] or {continue}[j + dir.y] or {continue}
					if new_spot == "@" || new_spot == "x"{
						touch += 1
					}
				}

				if touch < 4 {
					input[i][j] = "x"
					valid += 1
				}
			}
		}

		for i,_ in input {
			for j, _ in input {
				if input[i][j] == "x" {
					input[i][j] = "."
				}
			}
		}

		total_valid += valid
	}

	println(total_valid)
}

struct Dir {
	x int
	y int
}
