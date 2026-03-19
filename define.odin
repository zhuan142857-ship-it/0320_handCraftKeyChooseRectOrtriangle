package a

Position :: struct {
	x, y: f32,
}

Color :: struct {
	r, g, b, a: f32,
}

Colors :: struct {
	c825, c333, c285: Color,
}

Shape :: enum {
	noShapeInChoice,
	square,
	triangle,
}
