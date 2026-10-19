{
	"type": "fx",
	"duration": 2,
	"cullingRadius": 4.6,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{
					"type": "reference",
					"name": "Ref_Plain",
					"source": "tests/Ref_Override.fx",
					"x": -2.2,
					"y": -2.2
				},
				{
					"type": "reference",
					"name": "Ref_Overridden",
					"source": "tests/Ref_Override.fx",
					"x": 2.2,
					"y": -2.2,
					"editMode": "Override",
					"overrides": {
						"children": {
							"FXRoot": {
								"children": {
									"A": {
										"scaleX": 1.6,
										"scaleY": 1.6,
										"children": {
											"EmissiveMult": { "props": { "power": 8 } }
										}
									},
									"B@1": { "z": -1.2 },
									"C": null
								}
							}
						}
					}
				},
				{
					"type": "reference",
					"name": "Ref_OverrideWithoutEditMode",
					"source": "tests/Ref_Override.fx",
					"x": -2.2,
					"y": 2.2,
					"overrides": {
						"children": {
							"FXRoot": {
								"children": {
									"B": { "@index": 3 },
									"D": {
										"type": "polygon",
										"name": "D",
										"kind": 1,
										"args": [ 16, 360, 0, 1 ],
										"z": -1.2,
										"scaleX": 0.6,
										"scaleY": 0.6,
										"children": [
											{
												"type": "material",
												"name": "material",
												"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
												"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
											}
										]
									}
								}
							}
						}
					}
				},
				{
					"type": "subFX",
					"name": "SubFX_Overridden",
					"source": "tests/Ref_Override.fx",
					"x": 2.2,
					"y": 2.2,
					"time": 0.4,
					"editMode": "Override",
					"overrides": {
						"children": {
							"FXRoot": {
								"children": {
									"A": {
										"children": {
											"rotation:y": {
												"keys": [
													{ "time": 0, "value": 0, "mode": 2 },
													{ "time": 2, "value": -1, "mode": 2 }
												]
											}
										}
									},
									"B": null,
									"C": { "scaleX": 1.2, "scaleY": 1.2 }
								}
							}
						}
					}
				}
			]
		}
	]
}
