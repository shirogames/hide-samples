{
	"type": "fx",
	"duration": 1,
	"cullingRadius": 3.5,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{
					"type": "object",
					"name": "FloatParamOnMesh",
					"x": -3.371,
					"y": 0.871,
					"z": 1.768,
					"children": [
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 1.2,
							"scaleY": 1.2,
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
										"color": [ 1, 0.25, 0.25, 1 ],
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
												{ "time": 0.5, "value": 0.1, "mode": 2 },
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
					"name": "Vec2ParamOnMesh",
					"x": -1.957,
					"y": -0.543,
					"z": 1.768,
					"children": [
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 1.2,
							"scaleY": 1.2,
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
										"color": [ 0.3, 0.55, 1, 1 ],
										"mask": "Textures/Alphas/Clouds_Dissolve.png",
										"UVOffset": [ 0, 0 ],
										"UVScale": [ 2, 2 ],
										"alpha": 1
									},
									"children": [
										{
											"type": "curve",
											"name": "UVOffset:x",
											"keys": [
												{ "time": 0, "value": 0, "mode": 2 },
												{ "time": 1, "value": 1, "mode": 2 }
											]
										},
										{
											"type": "curve",
											"name": "UVOffset:y",
											"keys": [
												{ "time": 0, "value": 0, "mode": 2 },
												{ "time": 1, "value": -1, "mode": 2 }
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
					"name": "ColorParamHSL",
					"x": -0.543,
					"y": -1.957,
					"z": 1.768,
					"children": [
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 1.2,
							"scaleY": 1.2,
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
										"color": [ 1, 1, 1, 1 ],
										"mask": "Textures/Alphas/Clouds_Dissolve.png",
										"UVOffset": [ 0, 0 ],
										"UVScale": [ 1, 1 ],
										"alpha": 1
									},
									"children": [
										{
											"type": "curve",
											"name": "color:h",
											"keys": [
												{ "time": 0, "value": 0, "mode": 2 },
												{ "time": 1, "value": 6.2832, "mode": 2 }
											]
										},
										{
											"type": "curve",
											"name": "color:s",
											"keys": [
												{ "time": 0, "value": 1, "mode": 2 }
											]
										},
										{
											"type": "curve",
											"name": "color:l",
											"keys": [
												{ "time": 0, "value": 0.5, "mode": 2 }
											]
										},
										{
											"type": "curve",
											"name": "color:a",
											"keys": [
												{ "time": 0, "value": 1, "mode": 2 },
												{ "time": 1, "value": 0.3, "mode": 2 }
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
					"name": "LegacyUppercaseCurveName",
					"x": 0.871,
					"y": -3.371,
					"z": 1.768,
					"children": [
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 1.2,
							"scaleY": 1.2,
							"rotationX": 90,
							"rotationZ": 135,
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less", "emissive": 1 } },
									"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
								},
								{
									"type": "shader",
									"name": "EmissiveMult",
									"source": "hrt.shader.EmissiveMult",
									"isInstance": true,
									"props": { "power": 1 },
									"children": [
										{
											"type": "curve",
											"name": "Power",
											"keys": [
												{ "time": 0, "value": 4, "mode": 2 },
												{ "time": 1, "value": 0, "mode": 2 }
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
					"name": "ShaderOnParentSubtree",
					"x": -1.84,
					"y": 1.84,
					"children": [
						{
							"type": "shader",
							"name": "EmissiveMult",
							"source": "hrt.shader.EmissiveMult",
							"isInstance": true,
							"props": { "power": 1 },
							"children": [
								{
									"type": "curve",
									"name": "power",
									"keys": [
										{ "time": 0, "value": 5, "mode": 2 },
										{ "time": 1, "value": 0.1, "mode": 2 }
									]
								}
							]
						},
						{
							"type": "polygon",
							"name": "left",
							"kind": 0,
							"args": [ 0 ],
							"x": -0.4,
							"scaleX": 0.75,
							"scaleY": 0.75,
							"rotationX": 90,
							"rotationZ": 135,
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less", "emissive": 1 } },
									"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
								}
							]
						},
						{
							"type": "polygon",
							"name": "right",
							"kind": 0,
							"args": [ 0 ],
							"x": 0.4,
							"scaleX": 0.75,
							"scaleY": 0.75,
							"rotationX": 90,
							"rotationZ": 135,
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less", "emissive": 1 } },
									"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
								}
							]
						}
					]
				},
				{
					"type": "object",
					"name": "ShaderUnderMaterial",
					"x": 0,
					"y": 0,
					"children": [
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 1.2,
							"scaleY": 1.2,
							"rotationX": 90,
							"rotationZ": 135,
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
									"diffuseMap": "Textures/Alphas/Gradient_Radial.png",
									"children": [
										{
											"type": "shader",
											"name": "DissolveBurn",
											"source": "hrt.shader.DissolveBurn",
											"isInstance": true,
											"props": {
												"noise": "Textures/Alphas/Clouds_Dissolve.png",
												"noiseScale": [ 1, 1 ],
												"noiseOffset": [ 0, 0 ],
												"dissolveWidth": 0.15,
												"alphaThreshold": 0.1,
												"dissolveAmmount": 0.5,
												"colorBurn": [ 1, 0.4, 0, 1 ]
											},
											"children": [
												{
													"type": "curve",
													"name": "dissolveAmmount",
													"keys": [
														{ "time": 0, "value": 0, "mode": 2 },
														{ "time": 1, "value": 1, "mode": 2 }
													]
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
					"name": "GradientTextureParam",
					"x": 1.84,
					"y": -1.84,
					"children": [
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 1.2,
							"scaleY": 1.2,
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
													{ "position": 0.5, "color": -65281 },
													{ "position": 1, "color": -256 }
												],
												"resolution": 64,
												"isVertical": false,
												"interpolation": "Linear",
												"colorMode": 0
											}
										}
									},
									"children": [
										{
											"type": "curve",
											"name": "amount",
											"keys": [
												{ "time": 0, "value": 0, "mode": 2 },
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
					"type": "emitter",
					"name": "ShaderOnBatchedParticles",
					"props": {
						"alignMode": "Screen",
						"emitRate": 15,
						"maxCount": 40,
						"lifeTime": 1.5,
						"instScale": 0.5,
						"emitShape": "Sphere",
						"emitRad1": 0.6
					},
					"x": -0.609,
					"y": 3.209,
					"z": -1.838,
					"children": [
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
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
										"color": [ 0.4, 0.7, 1, 1 ],
										"mask": "Textures/Alphas/Caustic.png",
										"UVOffset": [ 0, 0 ],
										"UVScale": [ 1, 1 ],
										"alpha": 1
									},
									"children": [
										{
											"type": "curve",
											"name": "alpha",
											"keys": [
												{ "time": 0, "value": 0, "mode": 2 },
												{ "time": 0.25, "value": 1, "mode": 2 },
												{ "time": 1, "value": 0, "mode": 2 }
											]
										},
										{
											"type": "curve",
											"name": "UVOffset:y",
											"keys": [
												{ "time": 0, "value": 0, "mode": 2 },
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
					"type": "emitter",
					"name": "ShaderOnEmitterNode",
					"props": {
						"alignMode": "Screen",
						"emitRate": 15,
						"maxCount": 40,
						"lifeTime": 1.5,
						"instScale": 0.5,
						"emitShape": "Sphere",
						"emitRad1": 0.6
					},
					"x": 1.3,
					"y": 1.3,
					"z": -1.838,
					"children": [
						{
							"type": "shader",
							"name": "MaskColorAlpha",
							"source": "hrt.shader.MaskColorAlpha",
							"isInstance": true,
							"props": {
								"MULTIPLY": true,
								"color": [ 0.2, 1, 0.4, 1 ],
								"mask": "Textures/Alphas/Caustic.png",
								"UVOffset": [ 0, 0 ],
								"UVScale": [ 3, 3 ],
								"alpha": 1
							}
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
					"name": "ShaderDeepUnderTemplate",
					"props": {
						"alignMode": "Screen",
						"emitRate": 15,
						"maxCount": 40,
						"lifeTime": 1.5,
						"instScale": 0.5,
						"emitShape": "Sphere",
						"emitRad1": 0.6
					},
					"x": 3.209,
					"y": -0.609,
					"z": -1.838,
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png",
							"children": [
								{
									"type": "shader",
									"name": "MaskColorAlpha",
									"source": "hrt.shader.MaskColorAlpha",
									"isInstance": true,
									"props": {
										"MULTIPLY": true,
										"color": [ 1, 0.4, 0.2, 1 ],
										"mask": "Textures/Alphas/Caustic.png",
										"UVOffset": [ 0, 0 ],
										"UVScale": [ 3, 3 ],
										"alpha": 1
									},
									"children": [
										{
											"type": "curve",
											"name": "UVOffset:x",
											"keys": [
												{ "time": 0, "value": 0, "mode": 2 },
												{ "time": 1, "value": 1, "mode": 2 }
											]
										}
									]
								}
							]
						}
					]
				}
			]
		}
	]
}
