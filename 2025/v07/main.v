module main
import os
import b
import c
import time

fn main() {
	file := os.read_file("input")!
	mut input := file.split("\n")
	input.pop()

	swb := time.new_stopwatch()
	b.run(input)!
	println(swb.elapsed())
	swc := time.new_stopwatch()
	c.run(input)!
	println(swc.elapsed())
}
