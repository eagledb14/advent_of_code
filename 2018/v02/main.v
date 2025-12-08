module main
import os
import a
import b

fn main() {

	input := os.read_file("input")!

	mut split := input.split("\n")
	split.pop()

	b.run(split)
}
