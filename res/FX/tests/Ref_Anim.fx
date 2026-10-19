{
	"type": "fx",
	"duration": 2,
	"cullingRadius": 2.5,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{
					"type": "object",
					"name": "Mover",
					"children": [
						{
							"type": "curve",
							"name": "position:z",
							"keys": [
								{
									"time": 0,
									"value": 0,
									"mode": 2
								},
								{
									"time": 2,
									"value": 0.8,
									"mode": 2
								}
							]
						},
						{
							"type": "curve",
							"name": "rotation:y",
							"keys": [
								{
									"time": 0,
									"value": 0,
									"mode": 2
								},
								{
									"time": 2,
									"value": 0.25,
									"mode": 2
								}
							]
						},
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [
								0
							],
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": {
										"PBR": {
											"mode": "BeforeTonemapping",
											"blend": "Alpha",
											"shadows": false,
											"culling": "None",
											"colorMask": 255,
											"depthTest": "Less"
										}
									},
									"diffuseMap": "Textures/Alphas/a.png"
								}
							],
							"rotationX": 90,
							"scaleX": 0.5,
							"scaleY": 0.5
						}
					],
					"x": -1.2,
					"z": 0.5,
					"rotationX": 10
				},
				{
					"type": "polygon",
					"name": "Spinner",
					"kind": 0,
					"args": [
						0
					],
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": {
								"PBR": {
									"mode": "BeforeTonemapping",
									"blend": "Alpha",
									"shadows": false,
									"culling": "None",
									"colorMask": 255,
									"depthTest": "Less"
								}
							},
							"diffuseMap": "Textures/Alphas/a.png"
						},
						{
							"type": "curve",
							"name": "rotation:z",
							"keys": [
								{
									"time": 0,
									"value": 0,
									"mode": 2
								},
								{
									"time": 2,
									"value": 0.5,
									"mode": 2
								}
							]
						}
					],
					"x": 1.2,
					"z": 0.5,
					"rotationX": 90,
					"scaleX": 0.5,
					"scaleY": 0.5
				},
				{
					"type": "polygon",
					"name": "Faded",
					"kind": 0,
					"args": [
						0
					],
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": {
								"PBR": {
									"mode": "BeforeTonemapping",
									"blend": "Alpha",
									"shadows": false,
									"culling": "None",
									"colorMask": 255,
									"depthTest": "Less"
								}
							},
							"diffuseMap": "Textures/Alphas/a.png"
						},
						{
							"type": "shader",
							"name": "MaskColorAlpha",
							"source": "hrt.shader.MaskColorAlpha",
							"props": {
								"MULTIPLY": true,
								"color": [
									0.4,
									0.8,
									1,
									1
								],
								"mask": "Textures/Alphas/Caustic.png",
								"UVOffset": [
									0,
									0
								],
								"UVScale": [
									1,
									1
								],
								"alpha": 0.5
							},
							"children": [
								{
									"type": "curve",
									"name": "alpha",
									"keys": [
										{
											"time": 0,
											"value": 1,
											"mode": 2
										},
										{
											"time": 2,
											"value": 2,
											"mode": 2
										}
									]
								}
							]
						}
					],
					"x": 0,
					"z": -1,
					"rotationX": 90,
					"scaleX": 0.7,
					"scaleY": 0.7
				}
			]
		}
	]
}
