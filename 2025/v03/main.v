module main
import os
import a
import b

fn main() {
	file := os.read_file("input")!
	mut input := file.split("\n")
	input.pop()
	b.run(input)
}
