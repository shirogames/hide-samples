{
	"type": "fx",
	"duration": 1,
	"cullingRadius": 3.5,
	"parameters": [
		{ "color": 14622752, "def": 0.35, "name": "Progress", "type": "TBlend" },
		{ "color": 2119903, "def": 0.8, "name": "Length", "type": "TBlend" }
	],
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{
					"type": "curve",
					"name": "SharedWave",
					"keyMode": 0,
					"keys": [
						{ "time": 0, "value": 0, "prevHandle": { "dv": 0, "dt": -0.3 }, "nextHandle": { "dv": 0, "dt": 0.3 } },
						{ "time": 0.5, "value": 1, "prevHandle": { "dv": -0.5, "dt": -0.25 }, "nextHandle": { "dv": 0.5, "dt": 0.25 } },
						{ "time": 1, "value": 0, "prevHandle": { "dv": 0, "dt": -0.3 }, "nextHandle": { "dv": 0, "dt": 0.3 } }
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
							"type": "curve",
							"name": "position:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 1, "value": 1, "mode": 2 }
							],
							"blendMode": 3,
							"blendParam": "FXRoot.SharedWave"
						},
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 0.9,
							"scaleY": 0.9,
							"rotationX": 90,
							"rotationZ": 135,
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
					"name": "RefScaledOffset",
					"x": -0.46,
					"y": -1.94,
					"z": 1.7,
					"children": [
						{
							"type": "curve",
							"name": "position:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 1, "value": 1, "mode": 2 }
							],
							"blendMode": 3,
							"blendParam": "FXRoot.SharedWave",
							"scale": 0.5,
							"offset": -0.75
						},
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 0.9,
							"scaleY": 0.9,
							"rotationX": 90,
							"rotationZ": 135,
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
					"name": "BlendByParam",
					"x": -1.94,
					"y": -0.46,
					"z": 1.7,
					"children": [
						{
							"type": "curve",
							"name": "position:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 1, "value": 1, "mode": 2 }
							],
							"blendMode": 1,
							"blendParam": "Progress",
							"children": [
								{
									"type": "curve",
									"name": "0",
									"keys": [
										{ "time": 0, "value": -1, "mode": 2 },
										{ "time": 1, "value": -1, "mode": 2 }
									]
								},
								{
									"type": "curve",
									"name": "1",
									"keys": [
										{ "time": 0, "value": 0, "mode": 2 },
										{ "time": 1, "value": 1.5, "mode": 2 }
									]
								}
							]
						},
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 0.9,
							"scaleY": 0.9,
							"rotationX": 90,
							"rotationZ": 135,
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
					"name": "BlendMissingParam",
					"x": -3.42,
					"y": 1.02,
					"z": 1.7,
					"children": [
						{
							"type": "curve",
							"name": "position:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 1, "value": 1, "mode": 2 }
							],
							"blendMode": 1,
							"blendParam": "NotDeclared",
							"children": [
								{
									"type": "curve",
									"name": "0",
									"keys": [
										{ "time": 0, "value": -1, "mode": 2 },
										{ "time": 1, "value": -1, "mode": 2 }
									]
								},
								{
									"type": "curve",
									"name": "1",
									"keys": [
										{ "time": 0, "value": 1, "mode": 2 },
										{ "time": 1, "value": 1, "mode": 2 }
									]
								}
							]
						},
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 0.9,
							"scaleY": 0.9,
							"rotationX": 90,
							"rotationZ": 135,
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
					"name": "RemapByParam",
					"x": 2.07,
					"y": -2.37,
					"z": 0.21,
					"children": [
						{
							"type": "curve",
							"name": "position:z",
							"keys": [
								{ "time": 0, "value": -1, "mode": 2 },
								{ "time": 1, "value": 1, "mode": 2 }
							],
							"remapPath": "$param.Progress"
						},
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 0.9,
							"scaleY": 0.9,
							"rotationX": 90,
							"rotationZ": 135,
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
					"name": "RemapByCurve",
					"x": 0.59,
					"y": -0.89,
					"z": 0.21,
					"children": [
						{
							"type": "curve",
							"name": "position:z",
							"keys": [
								{ "time": 0, "value": -1, "mode": 2 },
								{ "time": 1, "value": 1, "mode": 2 }
							],
							"remapPath": "FXRoot.SharedWave"
						},
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 0.9,
							"scaleY": 0.9,
							"rotationX": 90,
							"rotationZ": 135,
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
					"name": "DeepRefSource",
					"x": -0.89,
					"y": 0.59,
					"z": 0.21,
					"children": [
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 0.9,
							"scaleY": 0.9,
							"rotationX": 90,
							"rotationZ": 135,
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
									"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
								},
								{
									"type": "shader",
									"name": "MaskColorAlpha",
									"source": "hrt.shader.MaskColorAlpha",
									"isInstance": true,
									"props": {
										"MULTIPLY": true,
										"color": [ 1, 0.6, 0.2, 1 ],
										"mask": "Textures/Alphas/Clouds_Dissolve.png",
										"UVOffset": [ 0, 0 ],
										"UVScale": [ 1, 1 ],
										"alpha": 1
									},
									"children": [
										{
											"type": "curve",
											"name": "alpha",
											"keys": [
												{ "time": 0, "value": 1, "mode": 2 },
												{ "time": 0.5, "value": 0.15, "mode": 2 },
												{ "time": 1, "value": 1, "mode": 2 }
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
							"type": "curve",
							"name": "scale",
							"keys": [
								{ "time": 0, "value": 1, "mode": 2 }
							],
							"blendMode": 3,
							"blendParam": "FXRoot.DeepRefSource.quad.MaskColorAlpha.alpha"
						},
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 0.9,
							"scaleY": 0.9,
							"rotationX": 90,
							"rotationZ": 135,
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
					"type": "emitter",
					"name": "RandomBlendRotation",
					"props": {
						"alignMode": "Screen",
						"emitType": "Burst",
						"burstParticleCount": 8,
						"maxCount": 40,
						"lifeTime": 1.4,
						"emitShape": "Cylinder",
						"emitRad1": 1,
						"instScale": 0.45,
						"simulationSpace": "World"
					},
					"x": 2.95,
					"y": -0.45,
					"z": -1.77,
					"scaleX": 2.8,
					"scaleY": 2.8,
					"scaleZ": 0.5,
					"children": [
						{
							"type": "curve",
							"name": "instRotation:z",
							"blendMode": 2,
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 }
							],
							"children": [
								{
									"type": "curve",
									"name": "0",
									"keys": [
										{ "time": 0, "value": 0, "mode": 2 },
										{ "time": 1, "value": -180, "mode": 2 }
									]
								},
								{
									"type": "curve",
									"name": "1",
									"keys": [
										{ "time": 0, "value": 0, "mode": 2 },
										{ "time": 1, "value": 180, "mode": 2 }
									]
								}
							]
						},
						{
							"type": "material",
							"name": "material",
							"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
							"diffuseMap": "Textures/Alphas/Gradient_Cyl.jpg"
						}
					]
				},
				{
					"type": "emitter",
					"name": "RemappedEmitterProps",
					"props": {
						"alignMode": "Screen",
						"emitRate": 8,
						"maxCount": 40,
						"lifeTime": 0.8,
						"instScale": 1.3,
						"emitShape": "Sphere",
						"emitRad1": 1,
						"simulationSpace": "World",
						"instStartWorldSpeed": [ 0, 0, 0.3 ]
					},
					"x": -0.45,
					"y": 2.95,
					"z": -1.77,
					"scaleX": 2.6,
					"scaleY": 2.6,
					"scaleZ": 2.6,
					"children": [
						{
							"type": "curve",
							"name": "instScale",
							"keys": [
								{ "time": 0, "value": 0.2, "mode": 2 },
								{ "time": 1, "value": 1.2, "mode": 2 }
							],
							"remapPath": "$param.Progress"
						},
						{
							"type": "curve",
							"name": "instRotation:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 1, "value": 180, "mode": 2 }
							],
							"remapPath": "FXRoot.SharedWave"
						},
						{
							"type": "material",
							"name": "material",
							"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						}
					]
				}
			]
		}
	]
}
