extends CollisionObject3D
class_name NPC

#Depending on when in the story you are, interacting with an NPC should
#give you a different conversation. The RichTextLabels variable keeps track of the scene.
var scene_number = 1

#The default prompt message when you go up to an NPC
@export var prompt_message = "Interact"

#Load in the dialogue file
@export var dialogue_file = "res://Dialogue/sample.txt"

#The UI that displays the dialogue
@onready
var dialogue_ui = $Dialogue

#keeps track of what line we're on in the scene
var line_count = 1
#this is the function that runs when the NPC is interacted with
func on_interact():
	#this is the array that holds the actual dialogue text
	var dialogue_lines = Array()
	dialogue_lines = load_from_file()
	#if the dialogue ui is not visible, then we know that this is the player's initial interaction
	if(dialogue_ui.visible == true):
		dialogue_ui.text = dialogue_lines[line_count].strip_edges()
		
		if(line_count < dialogue_lines.size()-1):
			line_count += 1
		else:
			dialogue_ui.hide()
			line_count = 1;
	else:
		dialogue_ui.show()
	
	print(" interacted with ", name)
	
	$AudioStreamPlayer3D.play()
	
#_on_ready runs once when the node is instantiated at the start of the game.
func _on_ready():
		
		$InteractRay.interacted.connect(on_interact)
		#just a debug print to verify it connects, can remove later
		if $InteractRay.interacted.is_connected(on_interact):
			print("interact signal is connected")
	
	
	#load from file function splits the dialogue into the current scene, 
	#and then splits the scene's dialogue into individual lines
	
func load_from_file():
	#open the dialogue file and save its whole text into a variable
	var file = FileAccess.open(dialogue_file, FileAccess.READ)
	var content = file.get_as_text()
	
	#build the scene marker string to look for
	var scene_marker = "|" + str(scene_number) + "|"
	var scene_dialogue = content.split(scene_marker)
	
	#the split function removes the |num| marker from the text
	#if the scene marker is the first thing in the string, then index 0 will be blank
	var current_scene_dialogue = scene_dialogue[1].split("`")
	
	#while there is more dialogue available, print it
	#start it at 1 instead of 0 because 0 is always a blank space
	
	for i in range(1, current_scene_dialogue.size()):
		print(current_scene_dialogue[int(i)])
	
	#return the array of lines in the current scene
	return current_scene_dialogue
	
