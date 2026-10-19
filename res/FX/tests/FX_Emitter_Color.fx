{
	"type": "fx",
	"duration": 2,
	"cullingRadius": 5.0,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{
					"type": "emitter",
					"name": "RandomColor_TwoColors",
					"props": {
						"alignMode": "Screen",
						"emitRate": 6,
						"maxCount": 14,
						"lifeTime": 1.5,
						"instScale": 0.8,
						"emitShape": "Sphere",
						"emitRad1": 1.1,
						"useRandomColor": true,
						"randomColor1": [ 1, 0.2, 0.1, 1 ],
						"randomColor2": [ 0.1, 0.4, 1, 1 ]
					},
					"x": 4.529,
					"y": -1.553,
					"z": -2.104,
					"scaleX": 2.2,
					"scaleY": 2.2,
					"scaleZ": 2.2,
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
					"name": "RandomGradient_Linear",
					"props": {
						"alignMode": "Screen",
						"emitRate": 6,
						"maxCount": 14,
						"lifeTime": 1.5,
						"instScale": 0.8,
						"emitShape": "Sphere",
						"emitRad1": 1.1,
						"useRandomColor": true,
						"useRandomGradient": true,
						"randomGradient": {
							"stops": [
								{ "position": 0, "color": -65536 },
								{ "position": 0.5, "color": -256 },
								{ "position": 1, "color": -16711681 }
							],
							"resolution": 64,
							"isVertical": false,
							"interpolation": "Linear",
							"colorMode": 0
						}
					},
					"x": 2.499,
					"y": 0.477,
					"z": -2.104,
					"scaleX": 2.2,
					"scaleY": 2.2,
					"scaleZ": 2.2,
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
					"name": "RandomGradient_Constant",
					"props": {
						"alignMode": "Screen",
						"emitRate": 6,
						"maxCount": 14,
						"lifeTime": 1.5,
						"instScale": 0.8,
						"emitShape": "Sphere",
						"emitRad1": 1.1,
						"useRandomColor": true,
						"useRandomGradient": true,
						"randomGradient": {
							"stops": [
								{ "position": 0, "color": -65536 },
								{ "position": 0.33, "color": -16711936 },
								{ "position": 0.66, "color": -16776961 }
							],
							"resolution": 64,
							"isVertical": true,
							"interpolation": "Constant",
							"colorMode": 0
						}
					},
					"x": 0.477,
					"y": 2.499,
					"z": -2.104,
					"scaleX": 2.2,
					"scaleY": 2.2,
					"scaleZ": 2.2,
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
					"name": "GradientMapLife",
					"props": {
						"alignMode": "Screen",
						"emitRate": 6,
						"maxCount": 14,
						"lifeTime": 1.5,
						"instScale": 0.8,
						"emitShape": "Sphere",
						"emitRad1": 1.1
					},
					"x": -1.553,
					"y": 4.529,
					"z": -2.104,
					"scaleX": 2.2,
					"scaleY": 2.2,
					"scaleZ": 2.2,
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
									"name": "GradientMapLife",
									"source": "hrt.shader.GradientMapLife",
									"isInstance": true,
									"props": {
										"colorMult": true,
										"destAlpha": true,
										"gradient": {
											"type": "gradient",
											"data": {
												"stops": [
													{ "position": 0, "color": -1 },
													{ "position": 0.4, "color": -16736 },
													{ "position": 1, "color": -65536 }
												],
												"resolution": 64,
												"isVertical": true,
												"interpolation": "Linear",
												"colorMode": 0
											}
										}
									}
								}
							]
						}
					]
				},
				{
					"type": "emitter",
					"name": "ParticleColorRandom",
					"props": {
						"alignMode": "Screen",
						"emitRate": 6,
						"maxCount": 14,
						"lifeTime": 1.5,
						"instScale": 0.8,
						"emitShape": "Sphere",
						"emitRad1": 1.1
					},
					"x": 1.553,
					"y": -4.529,
					"z": 2.104,
					"scaleX": 2.2,
					"scaleY": 2.2,
					"scaleZ": 2.2,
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
									"name": "ParticleColorRandom",
									"source": "hrt.shader.ParticleColorRandom",
									"isInstance": true,
									"props": {
										"gradient": {
											"type": "gradient",
											"data": {
												"stops": [
													{ "position": 0, "color": -16711681 },
													{ "position": 1, "color": -32640 }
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
						}
					]
				},
				{
					"type": "emitter",
					"name": "ParticleFade",
					"props": {
						"alignMode": "Screen",
						"emitRate": 6,
						"maxCount": 14,
						"lifeTime": 1.5,
						"instScale": 0.8,
						"emitShape": "Sphere",
						"emitRad1": 1.1
					},
					"x": -0.477,
					"y": -2.499,
					"z": 2.104,
					"scaleX": 2.2,
					"scaleY": 2.2,
					"scaleZ": 2.2,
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
									"name": "ParticleFade",
									"source": "hrt.shader.ParticleFade",
									"isInstance": true,
									"props": { "fadeInLife": 0.35, "fadeOutLife": 0.5, "power": 2 }
								}
							]
						}
					]
				},
				{
					"type": "emitter",
					"name": "EmitterColorCurve",
					"props": {
						"alignMode": "Screen",
						"emitRate": 6,
						"maxCount": 14,
						"lifeTime": 1.5,
						"instScale": 0.8,
						"emitShape": "Sphere",
						"emitRad1": 1.1
					},
					"x": -2.499,
					"y": -0.477,
					"z": 2.104,
					"scaleX": 2.2,
					"scaleY": 2.2,
					"scaleZ": 2.2,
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
								{ "time": 0, "value": 0.6, "mode": 2 }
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
					"name": "AdditiveBlend_Emissive",
					"props": {
						"alignMode": "Screen",
						"emitRate": 6,
						"maxCount": 14,
						"lifeTime": 1.5,
						"instScale": 0.8,
						"emitShape": "Sphere",
						"emitRad1": 1.1,
						"useRandomColor": true,
						"randomColor1": [ 1, 0.9, 0.5, 1 ],
						"randomColor2": [ 1, 0.4, 0.1, 1 ]
					},
					"x": -4.529,
					"y": 1.553,
					"z": 2.104,
					"scaleX": 2.2,
					"scaleY": 2.2,
					"scaleZ": 2.2,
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
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less", "emissive": 2.5, "drawOrder": "100" } },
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
											"name": "power",
											"keys": [
												{ "time": 0, "value": 3, "mode": 2 },
												{ "time": 1, "value": 0.2, "mode": 2 }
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
