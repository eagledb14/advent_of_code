module a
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
			}

			'L' {
				turn = -line[1..].int()
			}
			else {print("$code, $line")}
		}

		dial += turn

		for dial !in 0..100 {
			if dial < 0 {
				dial = 100 - math.abs(dial)
			}

			if dial > 99 {
				dial = math.abs(100 - dial)
			}
		println("$line, $dial")
		}


		// if dial < 0 {
		// 	dial = 100 + dial
		// }
		//
		// if dial > 99 {
		// 	println(dial)
		// 	dial = 100 - dial
		// }

		if dial == 0 {
			pass += 1
		}
	}
	println(pass)
}
