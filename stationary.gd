extends Control

## This script displays animated stationary states according to the variables below

var amplitude := 20.0
var points := 360  # Angular resolution
var time := 0.0
var frequency := 1.0

func _process(delta):
	time += delta
	queue_redraw()

func _draw():
	d_wave(Color.BLACK, 1)
	d_wave(Color(0, 0, 0, 0.4), -1)


func d_wave(color, dir: float):
	var polyline := []
	var center := get_viewport_rect().size / 2
	var radius := 50.0
	var radial_mode := 2  # Number of radial nodes
	var angular_mode := 2  # Number of angular nodes
	for i in range(points + 1):
		var theta := i * TAU / points  # Full circle
		var r := radius + dir * amplitude * sin(radial_mode * radius / 100.0) * cos(angular_mode * theta) * cos(2.0 * PI * frequency * time)
		var x := center.x + r * cos(theta)
		var y := center.y + r * sin(theta)
		polyline.append(Vector2(x, y))

	draw_polyline(polyline, color, 2.0)

	radius = 100.0
	radial_mode = 2  # Number of radial nodes
	angular_mode = 3  # Number of angular nodes
	polyline.clear()
	for i in range(points + 1):
		var theta := i * TAU / points  # Full circle
		var r := radius + dir * amplitude * sin(radial_mode * radius / 100.0) * cos(angular_mode * theta) * cos(2.0 * PI * frequency * time)
		var x := center.x + r * cos(theta)
		var y := center.y + r * sin(theta)
		polyline.append(Vector2(x, y))

	draw_polyline(polyline, color, 2.0)

	radius = 200.0
	radial_mode = 2  # Number of radial nodes
	angular_mode = 4  # Number of angular nodes
	polyline.clear()
	for i in range(points + 1):
		var theta := i * TAU / points  # Full circle
		var r := radius + dir * amplitude * sin(radial_mode * radius / 100.0) * cos(angular_mode * theta) * cos(2.0 * PI * frequency * time)
		var x := center.x + r * cos(theta)
		var y := center.y + r * sin(theta)
		polyline.append(Vector2(x, y))

	draw_polyline(polyline, color, 2.0)
