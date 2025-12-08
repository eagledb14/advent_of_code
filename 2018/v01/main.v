module main
import os
import a
import b

fn main() {
	input := os.read_file("input") or {panic(err)}

	mut split := input.split("\n")
	split.pop()
	b.run(split)
}
