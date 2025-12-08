module a

pub fn run(fresh []string, ids []u64) {
	ranges := parse_fresh(fresh)

	mut total_available := 0

	outer: for id in ids {
		for range in ranges {
			if id in range.start..range.end + 1 {
				total_available += 1
				continue outer
			}
		}
	}

	println(total_available)
}

fn parse_fresh(fresh []string) []Range {
	mut ranges := []Range{}

	for val in fresh {
		r := val.split("-")

		ranges << Range {
			start: r[0].u64(),
			end: r[1].u64(),
		}
	}

	return ranges
}

struct Range {
	start u64
	end u64
}
