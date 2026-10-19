{
	"type": "fx",
	"duration": 2.5,
	"cullingRadius": 4.3,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{
					"type": "emitter",
					"name": "MultiTemplate",
					"props": {
						"alignMode": "None",
						"emitRate": 4,
						"maxCount": 20,
						"lifeTime": 2.0,
						"instScale": 0.45,
						"instRotation_rand": [ 0, 0, 360 ],
						"emitShape": "Sphere",
						"emitRad1": 0.6,
						"simulationSpace": "World",
						"instStartWorldSpeed": [ 0, 0, 0.8 ]
					},
					"x": 3.049,
					"y": -1.759,
					"z": -0.912,
					"scaleX": 2.5,
					"scaleY": 2.5,
					"scaleZ": 2.5,
					"children": [
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 0.8,
							"scaleY": 0.8,
							"scaleZ": 0.8,
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
									"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
								}
							]
						},
						{
							"type": "polygon",
							"name": "disc",
							"kind": 1,
							"args": [ 12, 360, 0.5, 2 ],
							"scaleX": 1.9,
							"scaleY": 1.9,
							"scaleZ": 1.9,
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less", "emissive": 1.5 } },
									"diffuseMap": "Textures/Alphas/Gradient_Cyl.jpg"
								}
							]
						}
					]
				},
				{
					"type": "emitter",
					"name": "SphereTemplate",
					"props": {
						"alignMode": "None",
						"emitRate": 5,
						"maxCount": 25,
						"lifeTime": 0.9,
						"instScale": 0.45,
						"emitShape": "Cone",
						"emitAngle": 60,
						"emitOrientation": "Normal",
						"instStartSpeed": [ 1.5, 0, 0 ],
						"instWorldAcceleration": [ 0, 0, -3 ],
						"simulationSpace": "World"
					},
					"x": 1.514,
					"y": -0.224,
					"z": -0.912,
					"children": [
						{
							"type": "polygon",
							"name": "sphere",
							"kind": 3,
							"args": [ 12, 12 ],
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "Forward", "blend": "None", "shadows": false, "culling": "Back", "colorMask": 15, "depthTest": "Less" } }
								}
							]
						}
					]
				},
				{
					"type": "emitter",
					"name": "TrailsTemplate",
					"props": {
						"alignMode": "Screen",
						"emitRate": 4,
						"maxCount": 12,
						"lifeTime": 0.8,
						"instScale": 0.5,
						"emitShape": "Cone",
						"emitAngle": 50,
						"emitOrientation": "Normal",
						"instStartSpeed": [ 2.5, 0, 0 ],
						"instWorldAcceleration": [ 0, 0, -3 ],
						"simulationSpace": "World"
					},
					"x": -0.224,
					"y": 1.514,
					"z": -0.912,
					"children": [
						{
							"type": "trails",
							"name": "Trails",
							"startWidth": 0.15,
							"endWidth": 0,
							"lifetime": 0.5,
							"minSpeed": 0.5,
							"uvMode": "EStretch",
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
									"diffuseMap": "Textures/Alphas/Gradient_Cyl.jpg"
								},
								{
									"type": "shader",
									"name": "GradientFlat",
									"source": "hrt.shader.GradientFlat",
									"isInstance": true,
									"props": {
										"USE_SOURCE_UV": true,
										"amount": 1,
										"gradient": {
											"type": "gradient",
											"data": {
												"stops": [
													{ "position": 0, "color": -16711681 },
													{ "position": 1, "color": -65281 }
												],
												"resolution": 64,
												"isVertical": false,
												"interpolation": "Linear",
												"colorMode": 0
											}
										}
									}
								}
							]
						},
						{
							"type": "material",
							"name": "material",
							"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						}
					]
				},
				{
					"type": "emitter",
					"name": "ZeroScaleEmitter",
					"props": {
						"alignMode": "Screen",
						"emitRate": 20,
						"maxCount": 40,
						"lifeTime": 1,
						"instScale": 0.3,
						"emitShape": "Sphere",
						"emitRad1": 1,
						"simulationSpace": "World"
					},
					"x": 0.53,
					"y": -3.09,
					"z": 1.809,
					"scaleX": 0,
					"scaleY": 0,
					"scaleZ": 0,
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						}
					]
				},
				{
					"type": "emitter",
					"name": "DisabledTemplateSibling",
					"props": {
						"alignMode": "Screen",
						"emitRate": 8,
						"maxCount": 40,
						"lifeTime": 1,
						"instScale": 0.7,
						"emitShape": "Sphere",
						"emitRad1": 0.5
					},
					"x": -1.28,
					"y": -1.28,
					"z": 1.809,
					"scaleX": 2.2,
					"scaleY": 2.2,
					"scaleZ": 2.2,
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						},
						{
							"type": "polygon",
							"name": "disabled",
							"enabled": false,
							"kind": 1,
							"args": [ 16, 360, 0, 2 ],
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
				},
				{
					"type": "CullingContainer",
					"name": "CullingContainer",
					"cullDistance": 200,
					"x": -3.09,
					"y": 0.53,
					"z": 1.809,
					"children": [
						{
							"type": "emitter",
							"name": "InsideContainer",
							"scaleX": 2.2,
							"scaleY": 2.2,
							"scaleZ": 2.2,
							"props": {
								"alignMode": "Screen",
								"emitRate": 8,
								"maxCount": 40,
								"lifeTime": 1,
								"instScale": 0.7,
								"emitShape": "Sphere",
								"emitRad1": 0.5
							},
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
									"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
								}
							]
						}
					]
				},
				{
					"type": "object",
					"name": "StandaloneTrail",
					"x": -1.97,
					"y": 3.26,
					"z": -0.912,
					"scaleX": 2,
					"scaleY": 2,
					"scaleZ": 2,
					"children": [
						{
							"type": "curve",
							"name": "position:z",
							"keys": [
								{ "time": 0, "value": -1.2, "mode": 2 },
								{ "time": 0.5, "value": 1.2, "mode": 2 },
								{ "time": 1, "value": -1.2, "mode": 2 }
							],
							"loop": true
						},
						{
							"type": "trails",
							"name": "Trails",
							"startWidth": 0.25,
							"endWidth": 0,
							"lifetime": 0.8,
							"minSpeed": 0.2,
							"uvMode": "EStretch",
							"uvRepeat": "EClamp",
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
		}
	]
}
