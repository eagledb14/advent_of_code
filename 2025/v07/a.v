module a

pub fn run(input []string)! {
	mut splitters := []Point{}
	mut beams := []Point{}
	mut start := Point{}

	mut splits := 0
	depth := input.len

	for i, line in input {
		for j, r in line.runes() {
			p := Point{row:i, col:j}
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
	beams << start.inc()

	for _ in 0..depth {
		mut new_beams := []Point{}
		for beam in beams {
			new_beam := beam.inc()
			if new_beam in new_beams {
				continue
			} else if new_beam in splitters {
				new_beams << new_beam.split()
				splits += 1
			} else {
				new_beams << new_beam
			}
		}

		beams = new_beams.clone()
	}

	println(splits)

}

struct Point {
mut:
	row int
	col int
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
		row: sp[0].int(),
		col: sp[1].int()
	}
}

