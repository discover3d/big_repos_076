extends Node

class_name dice

func RollDice( count:int=1, faces:int=100 ) -> Array:
	var results : Array = [ count ]
	results.clear()
	print_debug( "Roll {C} d{F}".format( { "C":count , "F":faces } ) )
	for i in results:
		results.append( randi_range( 1, faces ) )
		print_debug( "Roll #{i} : {R}".format( { "i":i , "R":results[i] } ) )
	return results
