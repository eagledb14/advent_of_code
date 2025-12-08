module a

pub fn run(input []string) {
	mut twos := 0
	mut threes := 0


	for line in input {
		mut count := map[rune]int{}

		for r in line.runes() {
			count[r]++
		}

		for _, val in count {
			if val == 2 {
				twos += 1
				break
			}
		}

		for _, val in count {
			if val == 3 {
				threes += 1
				break
			}
		}
	}

	println("$twos, $threes")
	println(twos * threes)
}
