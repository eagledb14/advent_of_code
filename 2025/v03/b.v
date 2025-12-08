module b
import math

pub fn run(input []string) {
	mut total := i64(0)

	for line in input {
		mut jolt := line[line.len-12..line.len].split("").map(it.int())

		loop: for i := line.len-13; i >= 0; i-- {
			mut tmp_val := line.runes()[i].str().int()

			for ind, val in jolt {
				if val <= tmp_val {
					jolt[ind], tmp_val = tmp_val, val
				} else {
					continue loop
				}
			}

		}

		mut jolts := i64(0)
		for i, num in jolt {
			jolts += i64(math.pow(10, 11 - i)) * num
		}
		total += jolts
	}

	println(total)
}
