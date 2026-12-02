extends RefCounted
# Atomic replacement in the same user-data directory. Keep the last valid
# save as recovery; a failed write never truncates the primary file.
static func read_one(path: String, version: int) -> Dictionary:
	var file := FileAccess.open(path,FileAccess.READ)
	if file == null:
		return {}
	var decoded: Variant = JSON.parse_string(file.get_as_text())
	file.close()
	if not decoded is Dictionary:
		return {}
	var data: Dictionary = decoded
	if int(data.get("version",-1)) != version:
		return {}
	return data

static func read(path: String, version: int) -> Dictionary:
	var primary: Dictionary = read_one(path,version)
	if not primary.is_empty():
		return primary
	return read_one(path+".bak",version)

static func write_file(path: String, payload: String) -> bool:
	var file := FileAccess.open(path,FileAccess.WRITE)
	if file == null:
		return false
	file.store_string(payload)
	file.flush()
	var ok: bool = file.get_error()==OK
	file.close()
	return ok

static func replace_file(from: String, to: String) -> bool:
	return DirAccess.rename_absolute(ProjectSettings.globalize_path(from),ProjectSettings.globalize_path(to))==OK

static func write(path: String, data: Dictionary, version: int) -> bool:
	var payload: String = JSON.stringify(data)
	var pending: String = path+".tmp"
	if not write_file(pending,payload) or read_one(pending,version).is_empty():
		return false
	var previous: Dictionary = read_one(path,version)
	if not previous.is_empty():
		var backup_pending: String = path+".bak.tmp"
		if not write_file(backup_pending,JSON.stringify(previous)) or not replace_file(backup_pending,path+".bak"):
			return false
	return replace_file(pending,path)
