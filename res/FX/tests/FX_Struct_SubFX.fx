{
	"type": "fx",
	"duration": 1.6,
	"cullingRadius": 4.1,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{
					"type": "subFX",
					"name": "AtTimeZero",
					"source": "tests/FX_SubFX_Child.fx",
					"x": 0.84,
					"y": -2.84,
					"z": 1.41,
					"scaleX": 2,
					"scaleY": 2,
					"scaleZ": 2
				},
				{
					"type": "subFX",
					"name": "Delayed_Scaled_Rotated",
					"source": "tests/FX_SubFX_Child.fx",
					"x": -1,
					"y": -1,
					"z": 1.41,
					"scaleX": 2.8,
					"scaleY": 2.8,
					"scaleZ": 2.8,
					"rotationX": 30,
					"rotationY": -20,
					"rotationZ": 45,
					"time": 0.7,
					"duration": 1
				},
				{
					"type": "subFX",
					"name": "Looping",
					"source": "tests/FX_SubFX_Child.fx",
					"x": -2.84,
					"y": 0.84,
					"z": 1.41,
					"scaleX": 2,
					"scaleY": 2,
					"scaleZ": 2,
					"time": 0.15,
					"loop": true
				},
				{
					"type": "subFX",
					"name": "Disabled",
					"source": "tests/FX_SubFX_Child.fx",
					"enabled": false,
					"x": 2.84,
					"y": -0.84,
					"z": -1.41,
					"scaleX": 2,
					"scaleY": 2,
					"scaleZ": 2
				},
				{
					"type": "reference",
					"name": "RefRing",
					"source": "tests/Ref_Ring.prefab",
					"x": 1,
					"y": 1,
					"z": -1.41,
					"children": [
						{
							"type": "curve",
							"name": "scale",
							"keys": [
								{ "time": 0, "value": 0.3, "mode": 2 },
								{ "time": 1.6, "value": 1.4, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "visibility",
							"keys": [
								{ "time": 0, "value": 1, "mode": 2 },
								{ "time": 1.6, "value": 0.45, "mode": 2 }
							]
						}
					]
				},
				{
					"type": "object",
					"name": "RefUnderObject",
					"x": -0.84,
					"y": 2.84,
					"z": -1.41,
					"children": [
						{
							"type": "curve",
							"name": "rotation:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 1.6, "value": 1, "mode": 2 }
							]
						},
						{
							"type": "reference",
							"name": "RefRing",
							"source": "tests/Ref_Ring.prefab",
							"x": 0.7,
							"scaleX": 0.6,
							"scaleY": 0.6,
							"scaleZ": 0.6
						}
					]
				},
				{
					"type": "event",
					"name": "loop",
					"time": 0.6,
					"duration": 0.6
				}
			]
		}
	]
}
