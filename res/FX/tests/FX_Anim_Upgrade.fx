{
	"type": "fx",
	"duration": 2,
	"cullingRadius": 3.5,
	"parameters": [
		{
			"color": 14622752,
			"def": 0.6,
			"name": "Mix",
			"type": "TBlend"
		}
	],
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{
					"type": "curve",
					"name": "SharedPulse",
					"keys": [
						{
							"time": 0,
							"value": 0,
							"mode": 0
						},
						{
							"time": 1,
							"value": 1,
							"mode": 0
						},
						{
							"time": 2,
							"value": 0,
							"mode": 0
						}
					],
					"keyMode": 0
				},
				{
					"type": "object",
					"name": "Position",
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
									"value": 0.6,
									"mode": 2
								}
							]
						},
						{
							"type": "curve",
							"name": "position:x",
							"keys": [
								{
									"time": 0.2,
									"value": 0,
									"mode": 2
								},
								{
									"time": 1.6,
									"value": -0.4,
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
					"x": -2.4,
					"y": 0.3,
					"z": 2.0
				},
				{
					"type": "polygon",
					"name": "RotAfterBase",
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
							"name": "rotation:y",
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
					"x": -0.8,
					"z": 2.0,
					"rotationX": 90,
					"scaleX": 0.5,
					"scaleY": 0.5
				},
				{
					"type": "polygon",
					"name": "RotPermuted",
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
							"name": "rotation:x",
							"keys": [
								{
									"time": 0,
									"value": 0,
									"mode": 2
								},
								{
									"time": 1,
									"value": 0.75,
									"mode": 2
								}
							],
							"loop": true
						}
					],
					"x": 0.8,
					"z": 2.0,
					"rotationX": 90,
					"rotationZ": 90,
					"scaleX": 0.5,
					"scaleY": 0.5
				},
				{
					"type": "polygon",
					"name": "RotSampled",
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
							"name": "rotation:x",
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
							"type": "curve",
							"name": "rotation:z",
							"keys": [
								{
									"time": 0,
									"value": 0,
									"mode": 2
								},
								{
									"time": 1.5,
									"value": 0.5,
									"mode": 2
								}
							]
						}
					],
					"x": 2.4,
					"z": 2.0,
					"rotationX": 70,
					"rotationY": 30,
					"rotationZ": 45,
					"scaleX": 0.5,
					"scaleY": 0.5
				},
				{
					"type": "polygon",
					"name": "ScaleUniform",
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
							"name": "scale",
							"keys": [
								{
									"time": 0,
									"value": 0.4,
									"mode": 2
								},
								{
									"time": 2,
									"value": 1.2,
									"mode": 2
								}
							]
						}
					],
					"x": -2.4,
					"z": 0.7,
					"rotationX": 90,
					"rotationZ": 30,
					"scaleX": 0.7,
					"scaleY": 0.4
				},
				{
					"type": "polygon",
					"name": "ScaleAxis",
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
							"name": "scale:y",
							"keys": [
								{
									"time": 0,
									"value": 1,
									"mode": 2
								},
								{
									"time": 2,
									"value": 0.3,
									"mode": 2
								}
							]
						}
					],
					"x": -0.8,
					"z": 0.7,
					"rotationX": 90,
					"rotationY": 40,
					"scaleX": 0.5,
					"scaleY": 0.6
				},
				{
					"type": "polygon",
					"name": "ScalePermuted",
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
							"name": "scale:x",
							"keys": [
								{
									"time": 0,
									"value": 1,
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
							"name": "scale:y",
							"keys": [
								{
									"time": 0,
									"value": 0.5,
									"mode": 2
								},
								{
									"time": 2,
									"value": 1.2,
									"mode": 2
								}
							]
						}
					],
					"x": 0.8,
					"z": 0.7,
					"rotationX": 90,
					"rotationZ": 90,
					"scaleX": 0.5,
					"scaleY": 0.6
				},
				{
					"type": "object",
					"name": "LocalRotation",
					"children": [
						{
							"type": "curve",
							"name": "localRotation:y",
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
							"scaleY": 0.5,
							"x": 0.15
						}
					],
					"x": 2.4,
					"z": 0.7
				},
				{
					"type": "object",
					"name": "RefUserA",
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
							"blendParam": "FXRoot.SharedPulse"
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
							"scaleX": 0.4,
							"scaleY": 0.4
						}
					],
					"x": -2.4,
					"z": -0.6
				},
				{
					"type": "object",
					"name": "RefUserB",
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
							"blendParam": "FXRoot.SharedPulse",
							"scale": 0.5,
							"offset": -0.2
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
							"scaleX": 0.4,
							"scaleY": 0.4
						}
					],
					"x": -0.8,
					"z": -0.39999999999999997
				},
				{
					"type": "object",
					"name": "Blend",
					"children": [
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
									"time": 1,
									"value": 1,
									"mode": 2
								}
							],
							"blendMode": 1,
							"blendParam": "Mix",
							"children": [
								{
									"type": "curve",
									"name": "0",
									"keys": [
										{
											"time": 0,
											"value": 0,
											"mode": 2
										},
										{
											"time": 2,
											"value": -0.4,
											"mode": 2
										}
									]
								},
								{
									"type": "curve",
									"name": "1",
									"keys": [
										{
											"time": 0,
											"value": 0,
											"mode": 2
										},
										{
											"time": 2,
											"value": 0.6,
											"mode": 2
										}
									]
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
							"scaleX": 0.4,
							"scaleY": 0.4
						}
					],
					"x": 0.8,
					"z": -0.6
				},
				{
					"type": "polygon",
					"name": "ShaderFloat",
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
									1,
									0.6,
									0.3,
									1
								],
								"mask": "Textures/Alphas/Caustic.png",
								"UVOffset": [
									0,
									0
								],
								"UVScale": [
									2,
									2
								],
								"alpha": 0.7
							},
							"children": [
								{
									"type": "curve",
									"name": "alpha",
									"keys": [
										{
											"time": 0,
											"value": 0.1,
											"mode": 2
										},
										{
											"time": 2,
											"value": 1.4,
											"mode": 2
										}
									]
								}
							]
						}
					],
					"x": 2.4,
					"z": -0.6,
					"rotationX": 90,
					"scaleX": 0.6,
					"scaleY": 0.6
				},
				{
					"type": "emitter",
					"name": "EmitterParams",
					"props": {
						"alignMode": "Screen",
						"emitShape": "Cone",
						"maxCount": 40,
						"lifeTime": 1.2,
						"lifeTimeRand": 0.2,
						"instScale": 0.3,
						"emitRate": 25,
						"instStartSpeed": [
							1.5,
							0,
							0
						],
						"instStartSpeed_rand": [
							0.6,
							0,
							0
						],
						"instScaleOverTime": 0.8,
						"emitAngle": 40,
						"simulationSpace": "World"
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
							"name": "emitRate",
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
							"name": "instStartSpeed:x",
							"keys": [
								{
									"time": 0,
									"value": 1,
									"mode": 2
								},
								{
									"time": 1,
									"value": 0.3,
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
							"type": "curve",
							"name": "instScaleOverTime",
							"keys": [
								{
									"time": 0,
									"value": 0.5,
									"mode": 2
								},
								{
									"time": 2,
									"value": 1.5,
									"mode": 2
								}
							]
						},
						{
							"type": "curve",
							"name": "emitAngle",
							"keys": [
								{
									"time": 0,
									"value": 0.2,
									"mode": 2
								},
								{
									"time": 2,
									"value": 1,
									"mode": 2
								}
							]
						}
					],
					"x": -2.1,
					"z": -1.9,
					"rotationY": -90
				},
				{
					"type": "emitter",
					"name": "EmitterMoving",
					"props": {
						"alignMode": "Screen",
						"emitShape": "Sphere",
						"maxCount": 40,
						"lifeTime": 1.2,
						"lifeTimeRand": 0.2,
						"instScale": 0.3,
						"emitRate": 15,
						"instStartSpeed": [
							0,
							0,
							1.2
						],
						"instOrbitSpeedOverTime": 1.5,
						"instOrbitSpeed": [
							0,
							0,
							2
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
							"name": "instStartSpeed:z",
							"keys": [
								{
									"time": 0,
									"value": 0.3,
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
							"type": "curve",
							"name": "instOrbitSpeedOverTime",
							"keys": [
								{
									"time": 0,
									"value": 1,
									"mode": 2
								},
								{
									"time": 2,
									"value": 0,
									"mode": 2
								}
							]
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
									"value": 1.2,
									"mode": 2
								}
							]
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
									"value": 0.25,
									"mode": 2
								}
							]
						}
					],
					"x": 0.20000000000000007,
					"z": -1.9,
					"rotationZ": 20
				}
			]
		}
	]
}
