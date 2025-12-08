module a

pub fn run(input []string) {
	mut total := 0

	for line in input {
		mut first := 0
		mut last := line.runes().last().str().int()
		// for i in line.len..0 {
		for i := line.len-2; i >= 0; i-- {
			ind := line.runes()[i].str().int()
			if ind >= first {
				if last < first {
					last = first
				}
				first = ind
			}

		}
		// println("${first}${last}")
		total += (first * 10) + last
	}

	println(total)
}
