module main
import os
import b

fn main() {
	file := os.read_file("input")!
	inputs := file.split("\n\n")

	fresh := inputs[0].split("\n")
	// ids := inputs[1].split("\n")
	//
	// a.run(fresh, ids.map(it.u64()).filter(it != 0))
	b.run(fresh)
}
