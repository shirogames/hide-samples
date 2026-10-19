{
	"type": "fx",
	"duration": 2,
	"cullingRadius": 3.9,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"rotationX": 45,
			"rotationZ": -45,
			"children": [
				{
					"type": "object",
					"name": "R0_Tilted_Local",
					"z": 3.125,
					"children": [
						{
							"type": "polygon",
							"name": "ground",
							"kind": 0,
							"args": [
								0
							],
							"z": -0.04,
							"rotationX": 90,
							"scaleX": 3,
							"scaleY": 0.08,
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": {
										"PBR": {
											"mode": "BeforeTonemapping",
											"blend": "None",
											"shadows": false,
											"culling": "None",
											"colorMask": 255,
											"depthTest": "Less"
										}
									},
									"color": [
										0.3,
										0.3,
										0.3,
										1
									]
								}
							]
						},
						{
							"type": "emitter",
							"name": "Emitter",
							"x": -1.2,
							"z": 0.47,
							"props": {
								"alignMode": "Screen",
								"emitShape": "Cone",
								"emitAngle": 0,
								"emitRate": 8,
								"maxCount": 32,
								"lifeTime": 2,
								"warmUpTime": 2,
								"instScale": 0.25,
								"instStartSpeed": [
									1.2,
									0,
									0
								],
								"instAcceleration": [
									0,
									0,
									-6
								],
								"useCollision": true
							},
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
							],
							"rotationY": -12
						}
					],
					"rotationY": 12
				},
				{
					"type": "object",
					"name": "R1_Tilted_World",
					"z": 2.175,
					"children": [
						{
							"type": "polygon",
							"name": "ground",
							"kind": 0,
							"args": [
								0
							],
							"z": -0.04,
							"rotationX": 90,
							"scaleX": 3,
							"scaleY": 0.08,
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": {
										"PBR": {
											"mode": "BeforeTonemapping",
											"blend": "None",
											"shadows": false,
											"culling": "None",
											"colorMask": 255,
											"depthTest": "Less"
										}
									},
									"color": [
										0.3,
										0.3,
										0.3,
										1
									]
								}
							]
						},
						{
							"type": "emitter",
							"name": "Emitter",
							"x": -1.2,
							"z": 0.47,
							"props": {
								"alignMode": "Screen",
								"emitShape": "Cone",
								"emitAngle": 0,
								"emitRate": 8,
								"maxCount": 32,
								"lifeTime": 2,
								"warmUpTime": 2,
								"instScale": 0.25,
								"instStartSpeed": [
									1.2,
									0,
									0
								],
								"instAcceleration": [
									0,
									0,
									-6
								],
								"useCollision": true,
								"simulationSpace": "World"
							},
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
							],
							"rotationY": -12
						}
					],
					"rotationY": 12
				},
				{
					"type": "object",
					"name": "R2_Moving_Local",
					"z": 1.225,
					"children": [
						{
							"type": "polygon",
							"name": "ground",
							"kind": 0,
							"args": [
								0
							],
							"z": -0.04,
							"rotationX": 90,
							"scaleX": 3,
							"scaleY": 0.08,
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": {
										"PBR": {
											"mode": "BeforeTonemapping",
											"blend": "None",
											"shadows": false,
											"culling": "None",
											"colorMask": 255,
											"depthTest": "Less"
										}
									},
									"color": [
										0.3,
										0.3,
										0.3,
										1
									]
								}
							]
						},
						{
							"type": "emitter",
							"name": "Emitter",
							"x": -1.2,
							"z": 0.47,
							"props": {
								"alignMode": "Screen",
								"emitShape": "Cone",
								"emitAngle": 0,
								"emitRate": 8,
								"maxCount": 32,
								"lifeTime": 2,
								"warmUpTime": 2,
								"instScale": 0.25,
								"instStartSpeed": [
									1.2,
									0,
									0
								],
								"instAcceleration": [
									0,
									0,
									-6
								],
								"useCollision": true
							},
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
							"name": "position:z",
							"keys": [
								{
									"time": 0,
									"value": 0,
									"mode": 2
								},
								{
									"time": 1,
									"value": 0.3,
									"mode": 2
								},
								{
									"time": 2,
									"value": 0,
									"mode": 2
								}
							]
						}
					]
				},
				{
					"type": "object",
					"name": "R3_Moving_World",
					"z": 0.275,
					"children": [
						{
							"type": "polygon",
							"name": "ground",
							"kind": 0,
							"args": [
								0
							],
							"z": -0.04,
							"rotationX": 90,
							"scaleX": 3,
							"scaleY": 0.08,
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": {
										"PBR": {
											"mode": "BeforeTonemapping",
											"blend": "None",
											"shadows": false,
											"culling": "None",
											"colorMask": 255,
											"depthTest": "Less"
										}
									},
									"color": [
										0.3,
										0.3,
										0.3,
										1
									]
								}
							]
						},
						{
							"type": "emitter",
							"name": "Emitter",
							"x": -1.2,
							"z": 0.47,
							"props": {
								"alignMode": "Screen",
								"emitShape": "Cone",
								"emitAngle": 0,
								"emitRate": 8,
								"maxCount": 32,
								"lifeTime": 2,
								"warmUpTime": 2,
								"instScale": 0.25,
								"instStartSpeed": [
									1.2,
									0,
									0
								],
								"instAcceleration": [
									0,
									0,
									-6
								],
								"useCollision": true,
								"simulationSpace": "World"
							},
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
							"name": "position:z",
							"keys": [
								{
									"time": 0,
									"value": 0,
									"mode": 2
								},
								{
									"time": 1,
									"value": 0.3,
									"mode": 2
								},
								{
									"time": 2,
									"value": 0,
									"mode": 2
								}
							]
						}
					]
				},
				{
					"type": "object",
					"name": "R4_Rocking_Local",
					"z": -0.675,
					"children": [
						{
							"type": "polygon",
							"name": "ground",
							"kind": 0,
							"args": [
								0
							],
							"z": -0.04,
							"rotationX": 90,
							"scaleX": 3,
							"scaleY": 0.08,
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": {
										"PBR": {
											"mode": "BeforeTonemapping",
											"blend": "None",
											"shadows": false,
											"culling": "None",
											"colorMask": 255,
											"depthTest": "Less"
										}
									},
									"color": [
										0.3,
										0.3,
										0.3,
										1
									]
								}
							]
						},
						{
							"type": "emitter",
							"name": "Emitter",
							"x": -1.2,
							"z": 0.47,
							"props": {
								"alignMode": "Screen",
								"emitShape": "Cone",
								"emitAngle": 0,
								"emitRate": 8,
								"maxCount": 32,
								"lifeTime": 2,
								"warmUpTime": 2,
								"instScale": 0.25,
								"instStartSpeed": [
									1.2,
									0,
									0
								],
								"instAcceleration": [
									0,
									0,
									-6
								],
								"useCollision": true
							},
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
							"name": "rotation:y",
							"keys": [
								{
									"time": 0,
									"value": 0,
									"mode": 2
								},
								{
									"time": 1,
									"value": 0.03,
									"mode": 2
								},
								{
									"time": 2,
									"value": -0.03,
									"mode": 2
								}
							]
						}
					]
				},
				{
					"type": "object",
					"name": "R5_Rocking_World",
					"z": -1.625,
					"children": [
						{
							"type": "polygon",
							"name": "ground",
							"kind": 0,
							"args": [
								0
							],
							"z": -0.04,
							"rotationX": 90,
							"scaleX": 3,
							"scaleY": 0.08,
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": {
										"PBR": {
											"mode": "BeforeTonemapping",
											"blend": "None",
											"shadows": false,
											"culling": "None",
											"colorMask": 255,
											"depthTest": "Less"
										}
									},
									"color": [
										0.3,
										0.3,
										0.3,
										1
									]
								}
							]
						},
						{
							"type": "emitter",
							"name": "Emitter",
							"x": -1.2,
							"z": 0.47,
							"props": {
								"alignMode": "Screen",
								"emitShape": "Cone",
								"emitAngle": 0,
								"emitRate": 8,
								"maxCount": 32,
								"lifeTime": 2,
								"warmUpTime": 2,
								"instScale": 0.25,
								"instStartSpeed": [
									1.2,
									0,
									0
								],
								"instAcceleration": [
									0,
									0,
									-6
								],
								"useCollision": true,
								"simulationSpace": "World"
							},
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
							"name": "rotation:y",
							"keys": [
								{
									"time": 0,
									"value": 0,
									"mode": 2
								},
								{
									"time": 1,
									"value": 0.03,
									"mode": 2
								},
								{
									"time": 2,
									"value": -0.03,
									"mode": 2
								}
							]
						}
					]
				},
				{
					"type": "object",
					"name": "R6_Scaled_Local",
					"z": -2.575,
					"children": [
						{
							"type": "polygon",
							"name": "ground",
							"kind": 0,
							"args": [
								0
							],
							"z": -0.04,
							"rotationX": 90,
							"scaleX": 3,
							"scaleY": 0.08,
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": {
										"PBR": {
											"mode": "BeforeTonemapping",
											"blend": "None",
											"shadows": false,
											"culling": "None",
											"colorMask": 255,
											"depthTest": "Less"
										}
									},
									"color": [
										0.3,
										0.3,
										0.3,
										1
									]
								}
							]
						},
						{
							"type": "emitter",
							"name": "Emitter",
							"x": -1.2,
							"z": 0.47,
							"props": {
								"alignMode": "Screen",
								"emitShape": "Cone",
								"emitAngle": 0,
								"emitRate": 8,
								"maxCount": 32,
								"lifeTime": 2,
								"warmUpTime": 2,
								"instScale": 0.25,
								"instStartSpeed": [
									1.2,
									0,
									0
								],
								"instAcceleration": [
									0,
									0,
									-6
								],
								"useCollision": true
							},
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
						}
					],
					"scaleZ": 0.5
				},
				{
					"type": "object",
					"name": "R7_EmitterBelow",
					"z": -3.525,
					"children": [
						{
							"type": "polygon",
							"name": "ground",
							"kind": 0,
							"args": [
								0
							],
							"z": -0.04,
							"rotationX": 90,
							"scaleX": 3,
							"scaleY": 0.08,
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": {
										"PBR": {
											"mode": "BeforeTonemapping",
											"blend": "None",
											"shadows": false,
											"culling": "None",
											"colorMask": 255,
											"depthTest": "Less"
										}
									},
									"color": [
										0.3,
										0.3,
										0.3,
										1
									]
								}
							]
						},
						{
							"type": "emitter",
							"name": "Emitter",
							"x": -1.2,
							"z": -0.3,
							"props": {
								"alignMode": "Screen",
								"emitShape": "Cone",
								"emitAngle": 0,
								"emitRate": 8,
								"maxCount": 32,
								"lifeTime": 2,
								"warmUpTime": 2,
								"instScale": 0.25,
								"instStartSpeed": [
									1.2,
									0,
									0
								],
								"instAcceleration": [
									0,
									0,
									-6
								],
								"useCollision": true
							},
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
						}
					]
				}
			]
		}
	]
}
