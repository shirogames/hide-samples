{
	"type": "fx",
	"duration": 1,
	"cullingRadius": 3.5,
	"parameters": [
		{
			"color": 14622752,
			"def": 0.35,
			"name": "Progress",
			"type": "TBlend"
		},
		{
			"color": 2119903,
			"def": 0.8,
			"name": "Length",
			"type": "TBlend"
		}
	],
	"version": 2,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{
					"type": "fxcurve",
					"name": "SharedWave",
					"keys": [
						{
							"time": 0,
							"value": 0,
							"prevHandle": {
								"dv": 0,
								"dt": -0.3
							},
							"nextHandle": {
								"dv": 0,
								"dt": 0.3
							}
						},
						{
							"time": 0.5,
							"value": 1,
							"prevHandle": {
								"dv": -0.5,
								"dt": -0.25
							},
							"nextHandle": {
								"dv": 0.5,
								"dt": 0.25
							}
						},
						{
							"time": 1,
							"value": 0,
							"prevHandle": {
								"dv": 0,
								"dt": -0.3
							},
							"nextHandle": {
								"dv": 0,
								"dt": 0.3
							}
						}
					]
				},
				{
					"type": "object",
					"name": "RefPlain",
					"x": 1.02,
					"y": -3.42,
					"z": 1.7,
					"children": [
						{
							"type": "fxcurve",
							"name": "position:z",
							"keys": [
								{
									"time": 0,
									"value": 1.7,
									"prevHandle": {
										"dv": 0,
										"dt": -0.3
									},
									"nextHandle": {
										"dv": 0,
										"dt": 0.3
									}
								},
								{
									"time": 0.20036938687939665,
									"value": 2.4417097091674806,
									"prevHandle": {
										"dv": -0.5,
										"dt": -0.25
									},
									"nextHandle": {
										"dv": 0.5,
										"dt": 0.25
									}
								},
								{
									"time": 1,
									"value": 1.7,
									"prevHandle": {
										"dv": 0,
										"dt": -0.3
									},
									"nextHandle": {
										"dv": 0,
										"dt": 0.3
									}
								}
							]
						},
						{
							"type": "polygon",
							"name": "quad",
							"scaleX": 0.9,
							"scaleY": 0.9,
							"rotationX": 90,
							"rotationZ": 135,
							"kind": 0,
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
						}
					]
				},
				{
					"type": "object",
					"name": "RefScaledOffset",
					"x": -0.46,
					"y": -1.94,
					"z": 1.7,
					"children": [
						{
							"type": "fxcurve",
							"name": "position:z",
							"keys": [
								{
									"time": 0,
									"value": 0.95,
									"prevHandle": {
										"dv": 0,
										"dt": -0.3
									},
									"nextHandle": {
										"dv": 0,
										"dt": 0.3
									}
								},
								{
									"time": 0.5,
									"value": 1.45,
									"prevHandle": {
										"dv": -0.25,
										"dt": -0.25
									},
									"nextHandle": {
										"dv": 0.25,
										"dt": 0.25
									}
								},
								{
									"time": 1,
									"value": 0.95,
									"prevHandle": {
										"dv": 0,
										"dt": -0.3
									},
									"nextHandle": {
										"dv": 0,
										"dt": 0.3
									}
								}
							]
						},
						{
							"type": "polygon",
							"name": "quad",
							"scaleX": 0.9,
							"scaleY": 0.9,
							"rotationX": 90,
							"rotationZ": 135,
							"kind": 0,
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
						}
					]
				},
				{
					"type": "object",
					"name": "BlendByParam",
					"x": -1.94,
					"y": -0.46,
					"z": 1.7,
					"children": [
						{
							"type": "fxcurve",
							"name": "position:z",
							"blendMode": "Blend",
							"param": "Progress",
							"datas": [
								{
									"keys": [
										{
											"time": 0,
											"value": 0.7,
											"mode": 2
										},
										{
											"time": 1,
											"value": 0.7,
											"mode": 2
										}
									]
								},
								{
									"keys": [
										{
											"time": 0,
											"value": 1.7,
											"mode": 2
										},
										{
											"time": 1,
											"value": 3.2,
											"mode": 2
										}
									]
								}
							]
						},
						{
							"type": "polygon",
							"name": "quad",
							"scaleX": 0.9,
							"scaleY": 0.9,
							"rotationX": 90,
							"rotationZ": 135,
							"kind": 0,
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
						}
					]
				},
				{
					"type": "object",
					"name": "BlendMissingParam",
					"x": -3.42,
					"y": 1.02,
					"z": 1.7,
					"children": [
						{
							"type": "fxcurve",
							"name": "position:z",
							"blendMode": "Blend",
							"param": "NotDeclared",
							"datas": [
								{
									"keys": [
										{
											"time": 0,
											"value": 0.7,
											"mode": 2
										},
										{
											"time": 1,
											"value": 0.7,
											"mode": 2
										}
									]
								},
								{
									"keys": [
										{
											"time": 0,
											"value": 2.7,
											"mode": 2
										},
										{
											"time": 1,
											"value": 2.7,
											"mode": 2
										}
									]
								}
							]
						},
						{
							"type": "polygon",
							"name": "quad",
							"scaleX": 0.9,
							"scaleY": 0.9,
							"rotationX": 90,
							"rotationZ": 135,
							"kind": 0,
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
						}
					]
				},
				{
					"type": "object",
					"name": "RemapByParam",
					"x": 2.07,
					"y": -2.37,
					"z": 0.21,
					"children": [
						{
							"type": "fxcurve",
							"name": "position:z",
							"param": "Progress",
							"keys": [
								{
									"time": 0,
									"value": -0.79,
									"mode": 2
								},
								{
									"time": 1,
									"value": 1.21,
									"mode": 2
								}
							]
						},
						{
							"type": "polygon",
							"name": "quad",
							"scaleX": 0.9,
							"scaleY": 0.9,
							"rotationX": 90,
							"rotationZ": 135,
							"kind": 0,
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
						}
					]
				},
				{
					"type": "object",
					"name": "RemapByCurve",
					"x": 0.59,
					"y": -0.89,
					"z": 0.21,
					"children": [
						{
							"type": "fxcurve",
							"name": "position:z",
							"keys": [
								{
									"time": 0,
									"value": -0.79,
									"mode": 2
								},
								{
									"time": 1,
									"value": 1.21,
									"mode": 2
								}
							]
						},
						{
							"type": "polygon",
							"name": "quad",
							"scaleX": 0.9,
							"scaleY": 0.9,
							"rotationX": 90,
							"rotationZ": 135,
							"kind": 0,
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
						}
					]
				},
				{
					"type": "object",
					"name": "DeepRefSource",
					"x": -0.89,
					"y": 0.59,
					"z": 0.21,
					"children": [
						{
							"type": "polygon",
							"name": "quad",
							"scaleX": 0.9,
							"scaleY": 0.9,
							"rotationX": 90,
							"rotationZ": 135,
							"kind": 0,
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
											0.2,
											1
										],
										"mask": "Textures/Alphas/Clouds_Dissolve.png",
										"UVOffset": [
											0,
											0
										],
										"UVScale": [
											1,
											1
										],
										"alpha": 1
									},
									"children": [
										{
											"type": "fxcurve",
											"name": "alpha",
											"keys": [
												{
													"time": 0,
													"value": 1,
													"mode": 2
												},
												{
													"time": 0.5,
													"value": 0.15,
													"mode": 2
												},
												{
													"time": 1,
													"value": 1,
													"mode": 2
												}
											]
										}
									]
								}
							]
						}
					]
				},
				{
					"type": "object",
					"name": "DeepRefUser",
					"x": -2.37,
					"y": 2.07,
					"z": 0.21,
					"children": [
						{
							"type": "fxcurve",
							"name": "scale",
							"blendMode": "Reference",
							"refPath": "FXRoot.DeepRefSource.quad.MaskColorAlpha.alpha"
						},
						{
							"type": "polygon",
							"name": "quad",
							"scaleX": 0.9,
							"scaleY": 0.9,
							"rotationX": 90,
							"rotationZ": 135,
							"kind": 0,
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
						}
					]
				},
				{
					"type": "emitter",
					"name": "RandomBlendRotation",
					"x": 2.95,
					"y": -0.45,
					"z": -1.77,
					"scaleX": 2.8,
					"scaleY": 2.8,
					"scaleZ": 0.5,
					"simulationSpace": "World",
					"emitType": "Burst",
					"maxCount": 40,
					"emitShape": "Cylinder",
					"alignMode": "Screen",
					"burstParticleCount": 8,
					"lifeTime": 1.4,
					"partRotation": {
						"z": {
							"mode": "CurveRange"
						}
					},
					"partScale": 0.45,
					"children": [
						{
							"type": "fxcurve",
							"name": "partRotation:z",
							"blendMode": "Range",
							"datas": [
								{
									"keys": [
										{
											"time": 0,
											"value": 0,
											"mode": 2
										},
										{
											"time": 1,
											"value": -180,
											"mode": 2
										}
									]
								},
								{
									"keys": [
										{
											"time": 0,
											"value": 0,
											"mode": 2
										},
										{
											"time": 1,
											"value": 180,
											"mode": 2
										}
									]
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
							"diffuseMap": "Textures/Alphas/Gradient_Cyl.jpg"
						}
					]
				},
				{
					"type": "emitter",
					"name": "RemappedEmitterProps",
					"x": -0.45,
					"y": 2.95,
					"z": -1.77,
					"scaleX": 2.6,
					"scaleY": 2.6,
					"scaleZ": 2.6,
					"simulationSpace": "World",
					"maxCount": 40,
					"alignMode": "Screen",
					"emitRate": 8,
					"lifeTime": 0.8,
					"startWorldSpeed": {
						"x": 0,
						"y": 0,
						"z": 0.3
					},
					"partRotation": {
						"z": {
							"mode": "Curve"
						}
					},
					"partScale": {
						"mode": "Curve"
					},
					"children": [
						{
							"type": "fxcurve",
							"name": "partScale",
							"param": "Progress",
							"keys": [
								{
									"time": 0,
									"value": 0.26,
									"mode": 2
								},
								{
									"time": 1,
									"value": 1.56,
									"mode": 2
								}
							]
						},
						{
							"type": "fxcurve",
							"name": "partRotation:z",
							"keys": [
								{
									"time": 0,
									"value": 0,
									"mode": 2
								},
								{
									"time": 1,
									"value": 180,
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
				}
			]
		}
	]
}