extends Resource
class_name SaveData

@export var coins : int = 0
@export var levelData : Dictionary[int, Array] = {
	0 : [0, false, false],
	1 : [0, false, false],
	2 : [2, false, false],
	3 : [0, false, false],
	4 : [0, false, false],
	5 : [4, false, false],
	6 : [0, false, false],
	7 : [0, false, false]
}
@export var storyLevel : int = 0

func getCompletionTier() -> int:
	var tier : int = 0
	var storyLevels : int = 0
	var completedLevels : int = 0
	for key in levelData.keys():
		if levelData[key][0] == 0:
			storyLevels += 1
		if levelData[key][1]:
			completedLevels+=1
	if storyLevel == storyLevels:
		tier +=1
	if completedLevels == levelData.size():
		tier+=1
	if coins ==  levelData.size():
		tier+=1
	return tier
