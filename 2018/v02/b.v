module b

pub fn run(input []string) {

	for a in input {
		for b in input {
			mut dif := 0

			for i in 0..a.len {
				if a[i] != b[i] {
					dif += 1
				}
			}

			if dif == 1 {
				for i in 0..a.len {
					if a[i] != b[i] {
						println(a[..i] + a[i+1..])
						return

					}
				}
				return
			}

		}
	}

}
