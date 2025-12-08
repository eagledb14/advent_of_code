module b
import math

pub fn run(fresh []string) {
	mut r := parse_fresh(fresh)
	ranges := merge_ranges(mut r)

	mut total_fresh := i64(0)

	dump(ranges)
	for range in ranges {
		total_fresh += range.end-range.start + 1
	}

	println(total_fresh)
}

fn merge_ranges(mut ranges []Range) []Range {
	mut result := []Range{}

	ranges.sort_with_compare(
		fn (a &Range, bb &Range) int {
			return int(a.start - bb.start)
		}
	)

	result << ranges.pop_left()

	for range in ranges {

		if range.start <= result[0].end {
			result[0].end = math.max(result[0].end, range.end)
		} else {
			result.insert(0, range)
		}
	}

	return result
}

fn parse_fresh(fresh []string) []Range {
	mut ranges := []Range{}

	for val in fresh {
		r := val.split("-")

		ranges << Range {
			start: r[0].i64(),
			end: r[1].i64(),
		}
	}

	return ranges
}

struct Range {
pub mut:
	start i64
	end i64
}
