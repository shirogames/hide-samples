{
	"type": "fx",
	"duration": 2,
	"cullingRadius": 1,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{
					"type": "subFX",
					"name": "HalfSpeed",
					"source": "tests/FX_SubFX_Child.fx",
					"speed": 0.5
				}
			]
		}
	]
}
