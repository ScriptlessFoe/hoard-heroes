extends Node
# TimelineManager

enum Timelines {
	# meta timelines
	NULL,
	TEST_TIMELINE,
	
	# rehearsal 1
	REHEARSAL_1_A,
	REHEARSAL_1_B,
	REHEARSAL_1_C,
	REHEARSAL_1_D,
	REHEARSAL_1_E,
	
	# rehearsal 2
	REHEARSAL_2_A,
	REHEARSAL_2_B,
	REHEARSAL_2_C,
	REHEARSAL_2_D,
	REHEARSAL_2_E,
	REHEARSAL_2_F,
	
	# rehearsal 3
	REHEARSAL_3_A,
	REHEARSAL_3_B,
	REHEARSAL_3_C,
	REHEARSAL_3_D,
	REHEARSAL_3_E,
	REHEARSAL_3_F,
	
	# showtime
	SHOWTIME_A,
	SHOWTIME_B,
	
	# special,
	MANGOES,
}

func start_timeline(timeline:Timelines) -> void:
	if timeline == Timelines.NULL:
		return
	
	var tlName:String = Timelines.keys()[timeline]
	tlName = tlName.to_lower()
	print("trying to load timeline: ", tlName)
	Dialogic.start_timeline(tlName)
	if Dialogic.current_timeline == null:
		print("timeline_manager: Dialogic timeline failed to load ", tlName)
		return
	await Dialogic.timeline_ended
	
	# clear Dialogic timeline to prevent next timelines from breaking
	await get_tree().process_frame
	Dialogic.end_timeline()
