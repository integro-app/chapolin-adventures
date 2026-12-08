extends RefCounted
# Static x buckets; indices are unchanged for existing save flags.
const CELL := 128.0
var buckets: Dictionary={}
var points: Array[Vector2]=[]
func clear() -> void:
	points.clear()
	buckets.clear()

func rebuild(source: Array[Vector2]) -> void:
	clear()
	points.assign(source)
	for i in range(points.size()):
		var key: int=floori(points[i].x/CELL)
		if not buckets.has(key):
			buckets[key]=[]
		buckets[key].append(i)
func within(left: float,right: float) -> Array[int]:
	var result: Array[int]=[]
	if right<left:
		return result
	for key in range(floori(left/CELL),floori(right/CELL)+1):
		if not buckets.has(key):
			continue
		for i in buckets[key]:
			if points[i].x>=left and points[i].x<=right:
				result.append(i)
	result.sort()
	return result
