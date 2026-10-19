{
	"type": "fx",
	"duration": 2,
	"cullingRadius": 3,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{
					"type": "subFX",
					"name": "Overridden",
					"source": "tests/Ref_Parent.fx",
					"x": -1.2,
					"overrides": {
						"#v": 1,
						"children": {
							"FXRoot": {
								"children": {
									"Shear": {
										"rotationZ": -60,
										"children": {
											"Marker": {
												"x": 0.7
											},
											"scale:z": {
												"keys": [
													{
														"time": 0,
														"value": 0.2,
														"mode": 2
													},
													{
														"time": 2,
														"value": 1.4,
														"mode": 2
													}
												]
											}
										}
									}
								}
							}
						}
					}
				},
				{
					"type": "subFX",
					"name": "Plain",
					"source": "tests/Ref_Parent.fx",
					"x": 1.2
				}
			]
		}
	]
}
