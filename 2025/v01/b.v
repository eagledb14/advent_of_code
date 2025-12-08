module b
import math

pub fn run(lines []string) {
	mut dial := 50
	mut pass := 0

	for line in lines {
		code := line.runes()[0]
		mut turn := 0

		match code.str() {
			'R' {
				turn = line[1..].int()
				pass += (dial + turn) / 100
				dial = (dial + turn) % 100
			}

			'L' {
				if dial == 0 {
					pass -= 1
				}
				turn = line[1..].int()

				if turn >= dial {
					pass += 1
					pass += (turn - dial) / 100
				}

				dial = (dial - turn) % 100
			}
			else {print("$code, $line")}
		}

		if dial < 0 {
			dial += 100
		}

		println("$line, $dial, $pass")
	}
	println(pass)
}
