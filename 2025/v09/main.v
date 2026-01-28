module main
import os
import a

fn main() {
	file := os.read_file("input")!
	mut input := file.split("\n")
	input.pop()
	a.run(input)

}
