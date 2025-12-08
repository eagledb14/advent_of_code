module main
import os
import a

fn main() {
	file := os.read_file("input")!
	input := file.split(",")
	a.run(input)
}
