module main
import os
import b

fn main() {
	file := os.read_file("input")!
	mut input := file.split("\n")
	mut split := input.map(it.split(""))
	split.pop()
	b.run(mut split)
}
