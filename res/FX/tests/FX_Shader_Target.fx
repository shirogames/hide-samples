{
	"type": "fx",
	"duration": 1,
	"cullingRadius": 1.52,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"x": 0.006,
			"y": 0.195,
			"z": -0.142,
			"children": [
				{
					"type": "ShaderTarget",
					"name": "Tint_LowPriority",
					"tag": "tint",
					"priority": 1,
					"children": [
						{
							"type": "object",
							"name": "shaders",
							"children": [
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
													{ "position": 0, "color": -65536 },
													{ "position": 1, "color": -256 }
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
					"type": "ShaderTarget",
					"name": "Tint_HighPriority",
					"tag": "tint",
					"priority": 5,
					"children": [
						{
							"type": "object",
							"name": "shaders",
							"children": [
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
													{ "position": 1, "color": -16711936 }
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
					"type": "ShaderTarget",
					"name": "Tint_Disabled_HighestPriority",
					"tag": "tint",
					"priority": 9,
					"enabled": false,
					"children": [
						{
							"type": "object",
							"name": "shaders",
							"children": [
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
													{ "position": 0, "color": -16776961 },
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
						}
					]
				},
				{
					"type": "ShaderTarget",
					"name": "NoTag_AlwaysApplied",
					"priority": 1,
					"children": [
						{
							"type": "object",
							"name": "shaders",
							"children": [
								{
									"type": "shader",
									"name": "DissolveBurn",
									"source": "hrt.shader.DissolveBurn",
									"isInstance": true,
									"props": {
										"noise": "Textures/Alphas/Clouds_Dissolve.png",
										"noiseScale": [ 2, 2 ],
										"noiseOffset": [ 0, 0 ],
										"dissolveWidth": 0.15,
										"alphaThreshold": 0.1,
										"dissolveAmmount": 0.35,
										"colorBurn": [ 1, 0.4, 0, 1 ]
									},
									"children": [
										{
											"type": "curve",
											"name": "dissolveAmmount",
											"keys": [
												{ "time": 0, "value": 0, "mode": 2 },
												{ "time": 1, "value": 0.7, "mode": 2 }
											]
										}
									]
								}
							]
						}
					]
				},
				{
					"type": "ShaderTarget",
					"name": "UnusedTag_OnlyCandidate",
					"tag": "glow",
					"priority": 3,
					"children": [
						{
							"type": "object",
							"name": "shaders",
							"children": [
								{
									"type": "shader",
									"name": "MaskColorAlpha",
									"source": "hrt.shader.MaskColorAlpha",
									"isInstance": true,
									"props": {
										"MULTIPLY": false,
										"color": [ 1, 1, 1, 1 ],
										"mask": "Textures/Alphas/Caustic.png",
										"UVOffset": [ 0, 0 ],
										"UVScale": [ 2, 2 ],
										"alpha": 1
									}
								}
							]
						}
					]
				},
				{
					"type": "ShaderTarget",
					"name": "ShaderNotUnderAnObject_Dropped",
					"tag": "dropped",
					"priority": 1,
					"children": [
						{
							"type": "shader",
							"name": "EmissiveMult",
							"source": "hrt.shader.EmissiveMult",
							"isInstance": true,
							"props": { "power": 8 }
						}
					]
				},
				{
					"type": "emitter",
					"name": "Halo",
					"props": {
						"alignMode": "Screen",
						"emitRate": 25,
						"maxCount": 40,
						"lifeTime": 1,
						"instScale": 0.28,
						"emitShape": "Sphere",
						"emitRad1": 0.6,
						"emitSurface": true,
						"simulationSpace": "World"
					},
					"x": -0.414,
					"y": -2.414,
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less", "emissive": 1.5 } },
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						}
					]
				}
			]
		}
	]
}
