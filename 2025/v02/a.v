module a


pub fn run(input []string) {
	ranges := parse_range(input)

	mut total := i64(0)

	for range in ranges {
		for id in range.start..range.end + 1 {

			if is_repeat(id.str()) {
				total += id
			}
		}
	}

	println(total)
}


fn is_repeat(id string) bool {
	half := id.len / 2

	first := id[0..half]
	last := id[half..id.len]

	return first == last
}


fn parse_range(input []string) []Range {
	mut ranges := []Range{}

	for line in input {
		split := line.split("-")
		ranges << Range {
			start: split[0].i64(),
			end: split[1].i64()
		}
	}

	return ranges
}

pub struct Range {
	start i64
	end i64
}
