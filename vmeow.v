module main

import rand

const responses = [
	'meow~',
	'mrrp~',
	'mjow~',
	'nya!~',
]

fn main() {
	println(responses[rand.int_in_range(0, responses.len)!])
}
