extends Node

var score = 0

func add_point():
	score += 1
	#if score == 1:
		#print("you have " + score + " coin")
		#
	#else:
		#print("you have " + score + " coins")
		
	return str(score)
