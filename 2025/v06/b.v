module b
import regex
import math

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
	signs_query := r"(\*|\+)\s*"

	mut sign_re := regex.regex_opt(signs_query) or {panic(err)}
	signs_row := sign_re.find_all_str(input.last())

	mut problems := []Math{}


	for sign in signs_row {
		mut nums := []string{}
		for mut line in input[..input.len-1] {
			index := math.min(sign.len, line.len)
			nums << line[..index]
			line = line[index..]
		}

		s := sign.replace(" ", "")
		problems << Math{
			nums: transpose(sign.len, nums),
			sign: s
		}
	}

	return problems
}

fn transpose(len int, nums []string) []int {
	mut transpose := []int{}

	for i in 0..len-1 {
		mut new_nums := ""
		for num in nums {
			new_nums += num.runes()[i].str().replace(" ", "")
		}
		transpose << new_nums.int()
	}

	return transpose
}

struct Math {
mut:
	sign string
	nums []int
}
