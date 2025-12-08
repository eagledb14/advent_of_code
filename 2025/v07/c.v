module c

pub fn run(input []string)! {
	mut splitters := []Point{}
	mut beams := map[string]u64{}
	mut start := Point{}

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
	beams[start.inc().str()] = 1

	for _ in 0..depth {
		mut new_beams := map[string]u64{}

		for beam, val in beams {
			new_beam := str_point(beam)!.inc()

			if new_beam.str() in new_beams {
				new_beams[new_beam.str()] += val
			} else if new_beam in splitters {
				split := new_beam.split()
				new_beams[split[0].str()] += val
				new_beams[split[1].str()] += val
			} else {
				new_beams[new_beam.str()] += val
			}
		}

		beams = new_beams.clone()
	}

	mut sum := u64(0)
	for _, val in beams {
		sum += val
	}
	println(sum)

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

