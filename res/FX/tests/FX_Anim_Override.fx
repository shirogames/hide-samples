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
					"source": "tests/Ref_Anim.fx",
					"x": -1.2,
					"overrides": {
						"#v": 1,
						"children": {
							"FXRoot": {
								"children": {
									"Mover": {
										"x": -0.6,
										"rotationX": 30,
										"children": {
											"position:z": {
												"keys": [
													{
														"time": 0,
														"value": 0.4,
														"mode": 2
													},
													{
														"time": 1,
														"value": -0.4,
														"mode": 2
													},
													{
														"time": 2,
														"value": 0.6,
														"mode": 2
													}
												]
											}
										}
									},
									"Spinner": {
										"rotationY": 35
									},
									"Faded": {
										"children": {
											"MaskColorAlpha": {
												"props": {
													"alpha": 0.8
												}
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
					"source": "tests/Ref_Anim.fx",
					"x": 1.2,
					"z": 0
				}
			]
		}
	]
}
