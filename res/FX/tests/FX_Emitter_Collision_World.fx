{
	"type": "fx",
	"duration": 2,
	"cullingRadius": 2.6,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"rotationX": 45,
			"rotationZ": -45,
			"children": [
				{
					"type": "object",
					"name": "R0_Elasticity1",
					"z": 1.9,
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
						}
					]
				},
				{
					"type": "object",
					"name": "R1_Elasticity05",
					"z": 1.3,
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
								"elasticity": 0.5,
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
						}
					]
				},
				{
					"type": "object",
					"name": "R2_Elasticity0",
					"z": 0.7,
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
								"elasticity": 0,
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
						}
					]
				},
				{
					"type": "object",
					"name": "R3_Kill1",
					"z": 0.1,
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
								"killOnCollision": 1,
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
						}
					]
				},
				{
					"type": "object",
					"name": "R4_Kill05",
					"z": -0.5,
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
								"killOnCollision": 0.5,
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
						}
					]
				},
				{
					"type": "object",
					"name": "R5_Kill1_SubEmitter",
					"z": -1.1,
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
								"killOnCollision": 1,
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
								},
								{
									"type": "emitter",
									"name": "Splash",
									"props": {
										"alignMode": "Screen",
										"emitShape": "Cone",
										"emitAngle": 120,
										"emitRate": 8,
										"maxCount": 60,
										"lifeTime": 0.4,
										"warmUpTime": 0,
										"instScale": 0.12,
										"instStartSpeed": [
											1,
											0,
											0
										],
										"instAcceleration": [
											0,
											0,
											0
										],
										"useCollision": false,
										"emitType": "Burst",
										"burstParticleCount": 5,
										"emitOrientation": "Normal"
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
				},
				{
					"type": "object",
					"name": "R6_FixedSpeed",
					"z": -1.7,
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
									0,
									0,
									0
								],
								"instAcceleration": [
									0,
									0,
									0
								],
								"useCollision": true,
								"instSpeed": [
									1.2,
									0,
									-1.5
								],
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
						}
					]
				},
				{
					"type": "object",
					"name": "R7_NoCollision",
					"z": -2.3,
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
								"useCollision": false,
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
						}
					]
				}
			]
		}
	]
}
