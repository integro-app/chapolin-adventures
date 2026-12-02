extends SceneTree
const Stage = preload("res://scripts/stage_test.gd")
const Story = preload("res://scripts/f01_story.gd")
func _initialize() -> void:
	var ok := Stage.story_dialogue("intro").size()==5 and Stage.story_dialogue("checkpoint").size()==3 and Stage.story_dialogue("rescue").size()==4
	for id in ["intro","checkpoint","rescue"]:
		for page in Stage.story_dialogue(id):
			var first: String = page["line1"]
			var second: String = page["line2"]
			ok = ok and Story.visible_line(first,0.0).is_empty()
			ok = ok and Story.visible_line(second,Story.reveal_seconds(page)+0.1,first.length())==second
	ok = ok and is_equal_approx(Story.entrance_offset(0.0),120.0) and is_equal_approx(Story.entrance_offset(1.0),0.0)
	ok = ok and is_equal_approx(Story.curtain_width(1.0),0.0)
	print("CA-F01-STORY-001: ", "OK" if ok else "FALHA")
	quit(0 if ok else 1)
