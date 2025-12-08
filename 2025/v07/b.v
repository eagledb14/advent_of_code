module b

pub fn run(input []string)! {
	mut splitters := []Point{}
	mut start := Point{}

	mut splits := u64(0)
	depth := input.len

	for i, line in input {
		for j, r in line.runes() {
			p := Point{row:u64(i), col:u64(j)}
			match r {
				`S` {
					start = p
				}
				`^` {
					splitters << p
				}
				else {}
			}
		}
	}

	beam := start.inc()
	mut memory := map[string]u64
	splits = search(depth, beam, splitters, mut memory)

	println(splits)

}

fn search(depth int, beam Point, splitters []Point, mut memory map[string]u64) u64 {
	if depth == 0 {
		return 1
	}

	mut total := u64(0)

	new_beam := beam.inc()
	if new_beam.str() in memory {
		total += memory[new_beam.str()]
	} else if new_beam in splitters {
		for b in new_beam.split() {
			val := search(depth - 1, b, splitters, mut memory)
			memory[b.str()] = val
			total += val
		}
	} else {
		val := search(depth - 1, new_beam, splitters, mut memory)
		memory[new_beam.str()] = val
		total += val
	}

	return total
}

struct Point {
mut:
	row u64
	col u64
}

fn (p Point) inc() Point {
	return Point {
		row: p.row + 1,
		col: p.col
	}
}

fn (p Point) split() []Point {
	return [
		Point {
			row: p.row,
			col: p.col+1
		},
		Point {
			row: p.row,
			col: p.col-1
		}
	]
}

fn (p Point) str() string {
	return "${p.row}.${p.col}"
}

fn str_point(s string) !Point {
	sp := s.split(".")

	if sp.len != 2 {
		return error("Not Point String")
	}

	return Point {
		row: sp[0].u64(),
		col: sp[1].u64()
	}
}

