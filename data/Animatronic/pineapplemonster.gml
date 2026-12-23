Name: "Pineapple Monster",
Mechanic: "Will spawn pineapple that will drain power when touching your cursor at an increasing rate. Find him on the cameras and flash him with your flashlight if they start spawning too much",

Tags: ["SupportsSkins", "HasSP"], // Add Nonlethal

SalvageSprite: #s("PineappleMonster_SalvageLoc"),
Tile: #s("Tile_PineappleMonster"),

Lethality: "Manageable",
ScheduleType: 0,
DefenseProcedure: ["Office", "Turnaround", "Point & Click"],
SalvageValue: 800, // Adjust later

Object: #o("PineappleMonster"),

ExtrasRender: #FB("PineappleMonster"),
ExtrasDesc: ["TBA", "[iforgor]\nTBA\n\n[LoulouPopo]\nTBA"],

Voicelines: 
{
	Selection: #voc("Cheese_Selection"),
	DeathQuips: [#voc("Cheese_Deathquip1")],
	Deathcoin: #voc("Cheese_Deathcoin")
},

Colors: ["Orange", "Green", "White"],
Debut: { Name: "Pizza Tower", Year: 2023 },
VA: "N/A",
AnimatronicSet: "Pizza Tower",
SalvageHeight: 64