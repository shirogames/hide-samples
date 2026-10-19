{
	"type": "fx",
	"duration": 2,
	"cullingRadius": 3.5,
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
					"x": -2.4,
					"z": 2.0
				},
				{
					"type": "object",
					"name": "Gimbal",
					"children": [
						{
							"type": "curve",
							"name": "rotation:y",
							"keys": [
								{
									"time": 0,
									"value": 0.2,
									"mode": 2
								},
								{
									"time": 2,
									"value": 0.3,
									"mode": 2
								}
							]
						},
						{
							"type": "curve",
							"name": "rotation:x",
							"keys": [
								{
									"time": 0,
									"value": 0,
									"mode": 2
								},
								{
									"time": 2,
									"value": 0.3,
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
							"scaleX": 0.6,
							"scaleY": 0.4
						}
					],
					"x": -0.8,
					"z": 2.0,
					"rotationZ": 30
				},
				{
					"type": "emitter",
					"name": "ShearEmitter",
					"props": {
						"alignMode": "Screen",
						"emitShape": "Sphere",
						"maxCount": 40,
						"lifeTime": 1.2,
						"lifeTimeRand": 0.2,
						"instScale": 0.3,
						"emitRate": 20,
						"instStartSpeed": [
							1,
							0,
							0
						]
					},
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
											"blend": "Add",
											"shadows": false,
											"culling": "None",
											"colorMask": 255,
											"depthTest": "Less"
										}
									},
									"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
								}
							]
						},
						{
							"type": "curve",
							"name": "scale:x",
							"keys": [
								{
									"time": 0,
									"value": 1,
									"mode": 2
								},
								{
									"time": 2,
									"value": 0.2,
									"mode": 2
								}
							]
						},
						{
							"type": "curve",
							"name": "emitRate",
							"keys": [
								{
									"time": 0,
									"value": 1,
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
					"x": 0.8,
					"z": 2.0,
					"rotationZ": 35,
					"rotationX": 20,
					"scaleX": 0.8,
					"scaleY": 1.2
				},
				{
					"type": "object",
					"name": "Follower",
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
									"time": 1,
									"value": 1,
									"mode": 2
								}
							],
							"blendMode": 3,
							"blendParam": "FXRoot.Shear.Marker.position:x"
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
							"scaleX": 0.3,
							"scaleY": 0.3
						}
					],
					"x": 2.4,
					"z": 2.0
				},
				{
					"type": "lookAt",
					"name": "Looker",
					"target": "FXRoot.Shear.Marker",
					"x": 2.4,
					"z": 0.7,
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
							"scaleX": 0.3,
							"scaleY": 0.5
						}
					]
				}
			]
		}
	]
}
