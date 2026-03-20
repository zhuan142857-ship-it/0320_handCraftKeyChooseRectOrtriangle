package a

import "core:fmt"
import "core:slice"


createShape :: proc(winXY: Position) {
	mathXY: Position
	mathXY.x = winXY.x
	mathXY.y = 2160 - winXY.y

	verticesSlice: []Position
	if shape == Shape.triangle {
		vertices := triangleShape(mathXY)
		verticesSlice = slice.clone(vertices[:])
	}
	if shape == Shape.square {
		vertices := rectangleShape(mathXY)
		verticesSlice = slice.clone(vertices[:])
	}

	for v in verticesSlice {
		sixF32 := NDCAndColor(v)
		append(&vertex_data, ..sixF32[:])
	}
	delete(verticesSlice)
	vertex_count = u32(len(vertex_data) / 6)
}

NDCAndColor :: proc(vertex: Position, color := colors.c285) -> (sixF32: [6]f32) {
	r, g, b, a := color.r, color.g, color.b, color.a

	sixF32[0] = vertex.x / WIDTH * 2 - 1
	sixF32[1] = vertex.y / HEIGHT * 2 - 1
	sixF32[2] = r
	sixF32[3] = g
	sixF32[4] = b
	sixF32[5] = a
	return
}
