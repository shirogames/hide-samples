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
					"name": "Shear",
					"children": [
						{
							"type": "curve",
							"name": "scale:z",
							"keys": [
								{
									"time": 0,
									"value": 0,
									"mode": 2
								},
								{
									"time": 2,
									"value": 1,
									"mode": 2
								}
							]
						},
						{
							"type": "polygon",
							"name": "Face",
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
							"scaleX": 0.8,
							"scaleY": 0.6
						},
						{
							"type": "polygon",
							"name": "Marker",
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
									"name": "position:x",
									"keys": [
										{
											"time": 0,
											"value": 0,
											"mode": 2
										},
										{
											"time": 2,
											"value": 0.4,
											"mode": 2
										}
									]
								}
							],
							"x": 0.5,
							"scaleX": 0.2,
							"scaleY": 0.2
						}
					],
					"rotationX": -27.4,
					"rotationY": -17.7,
					"rotationZ": -120.3,
					"scaleX": 0.7,
					"scaleY": 0.81,
					"scaleZ": 1.1,
					"x": -0.6
				},
				{
					"type": "object",
					"name": "Other",
					"children": [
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
							"scaleX": 0.4,
							"scaleY": 0.4
						}
					],
					"x": 0.8
				}
			]
		}
	]
}
