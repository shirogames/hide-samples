{
	"type": "fx",
	"duration": 2,
	"cullingRadius": 3.6,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{
					"type": "subFX",
					"name": "Speed1",
					"source": "tests/FX_SubFX_Child.fx",
					"x": 1.047,
					"y": -2.347,
					"z": 0.919,
					"scaleX": 1.5,
					"scaleY": 1.5,
					"scaleZ": 1.5
				},
				{
					"type": "subFX",
					"name": "Speed0.5",
					"source": "tests/FX_SubFX_Child.fx",
					"x": -0.65,
					"y": -0.65,
					"z": 0.919,
					"scaleX": 1.5,
					"scaleY": 1.5,
					"scaleZ": 1.5,
					"speed": 0.5
				},
				{
					"type": "subFX",
					"name": "Speed2",
					"source": "tests/FX_SubFX_Child.fx",
					"x": -2.347,
					"y": 1.047,
					"z": 0.919,
					"scaleX": 1.5,
					"scaleY": 1.5,
					"scaleZ": 1.5,
					"speed": 2
				},
				{
					"type": "subFX",
					"name": "Speed2_Delayed",
					"source": "tests/FX_SubFX_Child.fx",
					"x": 2.447,
					"y": -0.947,
					"z": -1.061,
					"scaleX": 1.5,
					"scaleY": 1.5,
					"scaleZ": 1.5,
					"time": 0.6,
					"speed": 2
				},
				{
					"type": "subFX",
					"name": "Speed0.5_Loop",
					"source": "tests/FX_SubFX_Child.fx",
					"x": 0.75,
					"y": 0.75,
					"z": -1.061,
					"scaleX": 1.5,
					"scaleY": 1.5,
					"scaleZ": 1.5,
					"loop": true,
					"speed": 0.5
				},
				{
					"type": "subFX",
					"name": "Nested_Speed2_Of_Speed0.5",
					"source": "tests/Ref_SubFX_Speed.fx",
					"x": -0.947,
					"y": 2.447,
					"z": -1.061,
					"scaleX": 1.5,
					"scaleY": 1.5,
					"scaleZ": 1.5,
					"speed": 2
				}
			]
		}
	]
}
