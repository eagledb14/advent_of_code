module b

pub fn run(input []string) {
	mut total := 0

	mut frequency := map[int]int{}

	for true {
		for line in input {
			match rune(line[0]).str() {
				'+' {total += line[1..].int()}
				'-' {total -= line[1..].int()}
				else {println(line)}
			}

			frequency[total] += 1

			if frequency[total] == 2 {
				println(total)
				return
			}
		}
	}

	println(frequency)
}

