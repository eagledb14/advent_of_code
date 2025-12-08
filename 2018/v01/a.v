module a

pub fn run(input []string) {
	mut total := 0

	for line in input {
		match rune(line[0]).str() {
			'+' {total += line[1..].int()}
			'-' {total -= line[1..].int()}
			else {println(line)}
		}
	}
	println(total)
}

