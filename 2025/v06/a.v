module a

pub fn run(input []string) {
	problems := parse_input(input)
	mut total := u64(0)

	for prob in problems {
		mut answer := u64(0)
		match prob.sign {
			"+" {
				for num in prob.nums {
					answer += u64(num)
				}
			}
			"*" {
				answer += 1
				for num in prob.nums {
					answer *= u64(num)
				}
			}
			else {
				panic("${prob} oops")
			}
		}

		total += answer
	}

	println(total)
}

fn parse_input(input []string) []Math {
	mut first_line := input[0].split(" ").filter(it.len != 0)

	mut result := []Math{len: first_line.len}

	for i, res in first_line {
		result[i].nums << res.int()
	}

	for line in input[1..] {
		l := line.split(" ").filter(it.len != 0)

		for i, res in l {

			if res in ["+", "*"] {
				result[i].sign = res
			} else {
				result[i].nums << res.int()
			}
		}
	}
	// dump(result)

	return result
}


struct Math {
mut:
	sign string
	nums []int
}
