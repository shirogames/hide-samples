{
	"type": "fx",
	"duration": 2,
	"cullingRadius": 5.29,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"x": -0.189,
			"y": 0.305,
			"z": -0.082,
			"children": [
				{
					"type": "emitter",
					"name": "StartSpeed_Local_Rand",
					"x": 2.404,
					"y": -2.404,
					"z": -6.6,
					"props": {
						"lifeTime": 0.5,
						"alignMode": "Screen",
						"emitRate": 50,
						"maxCount": 80,
						"emitRad1": 0.2,
						"emitOrientation": "Normal",
						"randomGradient": {
							"stops": [
								{
									"position": 0,
									"color": -16777216
								},
								{
									"position": 1,
									"color": -1
								}
							],
							"resolution": 64,
							"isVertical": false,
							"interpolation": "Linear",
							"colorMode": 0
						},
						"instStartSpeed": [
							2,
							0,
							0
						],
						"instStartSpeed_rand": [
							1,
							0,
							0
						],
						"instScale": 0.35
					},
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": {
								"PBR": {
									"colorMask": 255,
									"culling": "None",
									"shadows": false,
									"blend": "Alpha",
									"mode": "BeforeTonemapping"
								}
							},
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						}
					]
				},
				{
					"type": "emitter",
					"name": "StartWorldSpeed_SimWorld",
					"x": 0.884,
					"y": -0.884,
					"z": 3.7,
					"rotationY": 40,
					"props": {
						"lifeTime": 0.7,
						"alignMode": "Screen",
						"simulationSpace": "World",
						"emitRate": 40,
						"maxCount": 80,
						"emitRad1": 0.2,
						"randomGradient": {
							"stops": [
								{
									"position": 0,
									"color": -16777216
								},
								{
									"position": 1,
									"color": -1
								}
							],
							"resolution": 64,
							"isVertical": false,
							"interpolation": "Linear",
							"colorMode": 0
						},
						"instStartWorldSpeed": [
							0,
							0,
							2
						],
						"instStartWorldSpeed_rand": [
							0.5,
							0.5,
							0.5
						],
						"instScale": 0.35
					},
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": {
								"PBR": {
									"colorMask": 255,
									"culling": "None",
									"shadows": false,
									"blend": "Alpha",
									"mode": "BeforeTonemapping"
								}
							},
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						}
					]
				},
				{
					"type": "emitter",
					"name": "FixedSpeed_Curve",
					"x": -0.884,
					"y": 0.884,
					"z": 3.7,
					"props": {
						"alignMode": "Screen",
						"emitRate": 35,
						"maxCount": 80,
						"emitRad1": 0.2,
						"randomGradient": {
							"stops": [
								{
									"position": 0,
									"color": -16777216
								},
								{
									"position": 1,
									"color": -1
								}
							],
							"resolution": 64,
							"isVertical": false,
							"interpolation": "Linear",
							"colorMode": 0
						},
						"instSpeed": [
							2,
							0,
							0
						],
						"instSpeed_rand": [
							0,
							0,
							1
						],
						"instWorldSpeed": [
							1,
							0,
							0
						],
						"instScale": 0.35
					},
					"children": [
						{
							"type": "curve",
							"name": "instSpeed:x",
							"keys": [
								{
									"time": 0,
									"value": 1,
									"mode": 2
								},
								{
									"time": 1,
									"mode": 2
								}
							]
						},
						{
							"type": "material",
							"name": "material",
							"props": {
								"PBR": {
									"colorMask": 255,
									"culling": "None",
									"shadows": false,
									"blend": "Alpha",
									"mode": "BeforeTonemapping"
								}
							},
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						}
					]
				},
				{
					"type": "emitter",
					"name": "FixedWorldSpeed",
					"x": 2.652,
					"y": -2.652,
					"z": 3.7,
					"rotationZ": 55,
					"props": {
						"lifeTime": 0.8,
						"alignMode": "Screen",
						"simulationSpace": "World",
						"emitRate": 35,
						"maxCount": 80,
						"emitRad1": 0.2,
						"randomGradient": {
							"stops": [
								{
									"position": 0,
									"color": -16777216
								},
								{
									"position": 1,
									"color": -1
								}
							],
							"resolution": 64,
							"isVertical": false,
							"interpolation": "Linear",
							"colorMode": 0
						},
						"instWorldSpeed": [
							0,
							0,
							1.5
						],
						"instWorldSpeed_rand": [
							0.8,
							0,
							0
						],
						"instScale": 0.35
					},
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": {
								"PBR": {
									"colorMask": 255,
									"culling": "None",
									"shadows": false,
									"blend": "Alpha",
									"mode": "BeforeTonemapping"
								}
							},
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						}
					]
				},
				{
					"type": "emitter",
					"name": "Acceleration_Local",
					"x": -2.351,
					"y": 2.051,
					"z": -0.6,
					"props": {
						"lifeTime": 0.8,
						"alignMode": "Screen",
						"emitRate": 35,
						"maxCount": 80,
						"emitShape": "Cone",
						"emitAngle": 60,
						"emitOrientation": "Normal",
						"randomGradient": {
							"stops": [
								{
									"position": 0,
									"color": -16777216
								},
								{
									"position": 1,
									"color": -1
								}
							],
							"resolution": 64,
							"isVertical": false,
							"interpolation": "Linear",
							"colorMode": 0
						},
						"instStartSpeed": [
							1.5,
							0,
							0
						],
						"instAcceleration": [
							0,
							0,
							-4
						],
						"instAcceleration_rand": [
							0,
							0,
							2
						],
						"instScale": 0.35
					},
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": {
								"PBR": {
									"colorMask": 255,
									"culling": "None",
									"shadows": false,
									"blend": "Alpha",
									"mode": "BeforeTonemapping"
								}
							},
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						}
					]
				},
				{
					"type": "emitter",
					"name": "WorldAcceleration_Dampen",
					"x": -2.704,
					"y": 2.404,
					"z": -6.6,
					"props": {
						"lifeTime": 1.2,
						"alignMode": "Screen",
						"simulationSpace": "World",
						"emitRate": 25,
						"maxCount": 80,
						"emitShape": "Cone",
						"emitAngle": 80,
						"emitOrientation": "Normal",
						"randomGradient": {
							"stops": [
								{
									"position": 0,
									"color": -16777216
								},
								{
									"position": 1,
									"color": -1
								}
							],
							"resolution": 64,
							"isVertical": false,
							"interpolation": "Linear",
							"colorMode": 0
						},
						"instWorldAcceleration": [
							0,
							0,
							-6
						],
						"instWorldAcceleration_rand": [
							0,
							0,
							2
						],
						"instStartSpeed": [
							3,
							0,
							0
						],
						"instDampen": 2.5,
						"instDampen_rand": 1,
						"instScale": 0.35
					},
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": {
								"PBR": {
									"colorMask": 255,
									"culling": "None",
									"shadows": false,
									"blend": "Alpha",
									"mode": "BeforeTonemapping"
								}
							},
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						}
					]
				},
				{
					"type": "emitter",
					"name": "MaxVelocity",
					"x": -2.952,
					"y": 2.652,
					"z": 3.7,
					"props": {
						"alignMode": "Screen",
						"emitRate": 25,
						"maxCount": 80,
						"emitShape": "Cone",
						"emitAngle": 80,
						"emitOrientation": "Normal",
						"randomGradient": {
							"stops": [
								{
									"position": 0,
									"color": -16777216
								},
								{
									"position": 1,
									"color": -1
								}
							],
							"resolution": 64,
							"isVertical": false,
							"interpolation": "Linear",
							"colorMode": 0
						},
						"instStartSpeed": [
							6,
							0,
							0
						],
						"instMaxVelocity": 1.2,
						"instScale": 0.35
					},
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": {
								"PBR": {
									"colorMask": 255,
									"culling": "None",
									"shadows": false,
									"blend": "Alpha",
									"mode": "BeforeTonemapping"
								}
							},
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						}
					]
				},
				{
					"type": "emitter",
					"name": "OrbitSpeed",
					"x": 2.051,
					"y": -2.051,
					"z": -0.6,
					"scaleX": 1.5,
					"scaleY": 1.5,
					"scaleZ": 1.5,
					"props": {
						"lifeTime": 1.8,
						"alignMode": "Screen",
						"emitRate": 20,
						"maxCount": 80,
						"emitShape": "Cylinder",
						"emitSurface": true,
						"randomGradient": {
							"stops": [
								{
									"position": 0,
									"color": -16777216
								},
								{
									"position": 1,
									"color": -1
								}
							],
							"resolution": 64,
							"isVertical": false,
							"interpolation": "Linear",
							"colorMode": 0
						},
						"instOrbitSpeed": [
							0,
							0,
							3
						],
						"instOrbitSpeed_rand": [
							0,
							0,
							1
						],
						"instScale": 0.35
					},
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": {
								"PBR": {
									"colorMask": 255,
									"culling": "None",
									"shadows": false,
									"blend": "Alpha",
									"mode": "BeforeTonemapping"
								}
							},
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						}
					]
				},
				{
					"type": "emitter",
					"name": "OrbitSpeedOverTime",
					"z": -0.6,
					"scaleX": 1.5,
					"scaleY": 1.5,
					"scaleZ": 1.5,
					"props": {
						"lifeTime": 1.8,
						"alignMode": "Screen",
						"emitRate": 20,
						"maxCount": 80,
						"emitShape": "Cylinder",
						"emitSurface": true,
						"randomGradient": {
							"stops": [
								{
									"position": 0,
									"color": -16777216
								},
								{
									"position": 1,
									"color": -1
								}
							],
							"resolution": 64,
							"isVertical": false,
							"interpolation": "Linear",
							"colorMode": 0
						},
						"instOrbitSpeed": [
							0,
							0,
							3
						],
						"instScale": 0.35
					},
					"children": [
						{
							"type": "curve",
							"name": "instOrbitSpeedOverTime",
							"keys": [
								{
									"time": 0,
									"value": 1,
									"mode": 2
								},
								{
									"time": 1,
									"mode": 2
								}
							]
						},
						{
							"type": "material",
							"name": "material",
							"props": {
								"PBR": {
									"colorMask": 255,
									"culling": "None",
									"shadows": false,
									"blend": "Alpha",
									"mode": "BeforeTonemapping"
								}
							},
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						}
					]
				},
				{
					"type": "emitter",
					"name": "SimulationSpace_Local_MovingParent",
					"z": -6.6,
					"props": {
						"alignMode": "Screen",
						"emitRate": 25,
						"maxCount": 80,
						"emitRad1": 0.1,
						"randomGradient": {
							"stops": [
								{
									"position": 0,
									"color": -16777216
								},
								{
									"position": 1,
									"color": -1
								}
							],
							"resolution": 64,
							"isVertical": false,
							"interpolation": "Linear",
							"colorMode": 0
						},
						"instStartWorldSpeed": [
							0,
							0,
							1
						],
						"instScale": 0.35
					},
					"children": [
						{
							"type": "curve",
							"name": "position:x",
							"keys": [
								{
									"time": 0,
									"mode": 2
								},
								{
									"time": 1,
									"value": 1,
									"mode": 2
								}
							],
							"loop": true
						},
						{
							"type": "material",
							"name": "material",
							"props": {
								"PBR": {
									"colorMask": 255,
									"culling": "None",
									"shadows": false,
									"blend": "Alpha",
									"mode": "BeforeTonemapping"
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