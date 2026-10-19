{
	"type": "fx",
	"duration": 2.5,
	"cullingRadius": 3.4,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"x": -0.375,
			"y": -0.031,
			"z": 0.287,
			"children": [
				{
					"type": "emitter",
					"name": "Parent",
					"props": {
						"alignMode": "Screen",
						"emitRate": 10,
						"maxCount": 20,
						"lifeTime": 0.8,
						"instScale": 0.8,
						"emitShape": "Cone",
						"emitAngle": 45,
						"emitOrientation": "Normal",
						"instStartSpeed": [ 2, 0, 0 ],
						"instWorldAcceleration": [ 0, 0, -3 ],
						"simulationSpace": "World"
					},
					"x": -1.441,
					"y": 0.87,
					"z": 0.403,
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						},
						{
							"type": "emitter",
							"name": "Splash",
							"props": {
								"alignMode": "Screen",
								"emitType": "Burst",
								"burstParticleCount": 6,
								"maxCount": 120,
								"lifeTime": 0.4,
								"instScale": 0.45,
								"emitShape": "Cone",
								"emitAngle": 120,
								"emitOrientation": "Normal",
								"instStartSpeed": [ 1.5, 0, 0 ],
								"simulationSpace": "World"
							},
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less", "emissive": 2 } },
									"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
								}
							]
						}
					]
				},
				{
					"type": "emitter",
					"name": "TwoSubEmitters",
					"props": {
						"alignMode": "Screen",
						"emitRate": 11,
						"maxCount": 15,
						"lifeTime": 0.7,
						"instScale": 0.8,
						"emitShape": "Cone",
						"emitAngle": 40,
						"emitOrientation": "Normal",
						"instStartSpeed": [ 2.5, 0, 0 ],
						"instWorldAcceleration": [ 0, 0, -4 ],
						"simulationSpace": "World"
					},
					"x": 0.105,
					"y": -0.675,
					"z": 0.403,
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						},
						{
							"type": "emitter",
							"name": "Sparks",
							"props": {
								"alignMode": "Screen",
								"emitType": "Burst",
								"burstParticleCount": 5,
								"maxCount": 90,
								"lifeTime": 0.3,
								"instScale": 0.4,
								"emitShape": "Sphere",
								"emitRad1": 0.2,
								"instStartSpeed": [ 1, 0, 0 ],
								"simulationSpace": "World"
							},
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less", "emissive": 2 } },
									"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
								}
							]
						},
						{
							"type": "emitter",
							"name": "Ripple",
							"props": {
								"alignMode": "Screen",
								"emitType": "Burst",
								"burstParticleCount": 1,
								"maxCount": 20,
								"lifeTime": 0.5,
								"instScale": 1.0,
								"simulationSpace": "World"
							},
							"scaleX": 0,
							"scaleY": 0,
							"scaleZ": 0,
							"children": [
								{
									"type": "curve",
									"name": "instScale",
									"keys": [
										{ "time": 0, "value": 0.2, "mode": 2 },
										{ "time": 1, "value": 1, "mode": 2 }
									]
								},
								{
									"type": "polygon",
									"name": "disc",
									"kind": 1,
									"args": [ 16, 360, 0.7, 2 ],
									"children": [
										{
											"type": "material",
											"name": "material",
											"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
											"diffuseMap": "Textures/Alphas/Gradient_Cyl.jpg"
										}
									]
								}
							]
						}
					]
				},
				{
					"type": "emitter",
					"name": "FollowSubEmitter",
					"props": {
						"alignMode": "Screen",
						"emitRate": 4,
						"maxCount": 10,
						"lifeTime": 1.2,
						"instScale": 0.6,
						"emitShape": "Cone",
						"emitAngle": 30,
						"emitOrientation": "Normal",
						"instStartSpeed": [ 2, 0, 0 ],
						"instWorldAcceleration": [ 0, 0, -2 ],
						"simulationSpace": "World"
					},
					"x": 1.6,
					"y": 0.9,
					"z": 0.403,
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						},
						{
							"type": "emitter",
							"name": "Trail",
							"props": {
								"alignMode": "Screen",
								"subEmitterKind": "Follow",
								"emitRate": 25,
								"maxCount": 40,
								"lifeTime": 0.5,
								"instScale": 0.3,
								"emitShape": "Sphere",
								"emitRad1": 0.05,
								"simulationSpace": "World"
							},
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less", "emissive": 2 } },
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
