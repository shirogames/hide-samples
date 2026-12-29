{
	"type": "fx",
	"duration": 3,
	"cullingRadius": 4,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{ "type": "event", "name": "Whoosh", "time": 0.1 },
				{ "type": "event", "name": "Impact", "time": 0.45 },
				{ "type": "event", "name": "loop", "time": 0.9, "duration": 1.1 },
				{ "type": "event", "name": "Flash", "time": 1.25 },
				{ "type": "event", "name": "Shockwave", "time": 1.7, "duration": 0.6 },
				{ "type": "event", "name": "end", "time": 3 },
				{
					"type": "subFX",
					"name": "Sparks_A",
					"source": "FX/tests/FX_SubFX_Child.fx",
					"time": 0.45,
					"x": 1.2,
					"y": -1.2,
					"z": 0.6
				},
				{
					"type": "subFX",
					"name": "Sparks_B",
					"source": "FX/tests/FX_SubFX_Child.fx",
					"time": 1.7,
					"duration": 0.8,
					"x": -1.2,
					"y": 1.2,
					"z": 0.6
				},
				{
					"type": "object",
					"name": "Core",
					"x": 0,
					"y": 0,
					"z": 1.2,
					"children": [
						{
							"type": "curve",
							"name": "scale",
							"keys": [
								{ "time": 0, "value": 0.2, "mode": 2 },
								{ "time": 0.45, "value": 1.4, "mode": 2 },
								{ "time": 0.9, "value": 1, "mode": 2 },
								{ "time": 2, "value": 1.1, "mode": 2 },
								{ "time": 2.8, "value": 0, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "rotation:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 3, "value": 1, "mode": 2 }
							]
						},
						{
							"type": "fxgradient",
							"name": "color",
							"data": {
								"stops": [
									{ "position": 0, "color": -1 },
									{ "position": 0.25, "color": -8054 },
									{ "position": 0.8, "color": -34278 },
									{ "position": 1.6, "color": -4188118 },
									{ "position": 2.4, "color": 2755092 }
								],
								"resolution": 64,
								"isVertical": false,
								"interpolation": "Linear",
								"colorMode": 0
							}
						},
						{
							"type": "polygon",
							"name": "CoreQuad",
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
									"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
								}
							]
						},
						{
							"type": "object",
							"name": "Halo",
							"x": 0,
							"y": 0,
							"z": 0,
							"children": [
								{
									"type": "curve",
									"name": "scale",
									"keys": [
										{ "time": 0, "value": 0.5, "mode": 2 },
										{ "time": 1.25, "value": 2.2, "mode": 2 },
										{ "time": 2, "value": 1.6, "mode": 2 }
									]
								},
								{
									"type": "fxgradient",
									"name": "color",
									"data": {
										"stops": [
											{ "position": 0, "color": 8377343 },
											{ "position": 0.45, "color": -8399873 },
											{ "position": 1.25, "color": -1 },
											{ "position": 2.2, "color": 3170559 }
										],
										"resolution": 64,
										"isVertical": false,
										"interpolation": "Cubic",
										"colorMode": 0
									}
								},
								{
									"type": "polygon",
									"name": "HaloQuad",
									"kind": 0,
									"args": [ 0 ],
									"scaleX": 1.6,
									"scaleY": 1.6,
									"rotationX": 90,
									"rotationZ": 135,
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
					"name": "Ring",
					"x": 0,
					"y": 0,
					"z": 0.3,
					"children": [
						{
							"type": "curve",
							"name": "position:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 1.7, "value": 0.4, "mode": 2 },
								{ "time": 2.3, "value": 1.2, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "scale:x",
							"keys": [
								{ "time": 1.6, "value": 0.2, "mode": 2 },
								{ "time": 2.3, "value": 3, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "scale:y",
							"keys": [
								{ "time": 1.6, "value": 0.2, "mode": 2 },
								{ "time": 2.3, "value": 3, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "visibility",
							"keys": [
								{ "time": 0, "value": 0, "mode": 3 },
								{ "time": 1.65, "value": 1, "mode": 3 },
								{ "time": 2.4, "value": 0, "mode": 3 }
							]
						},
						{
							"type": "fxgradient",
							"name": "color",
							"data": {
								"stops": [
									{ "position": 1.7, "color": -1 },
									{ "position": 1.9, "color": -11955 },
									{ "position": 2.1, "color": -45715 },
									{ "position": 2.3, "color": 16731501 }
								],
								"resolution": 64,
								"isVertical": false,
								"interpolation": "Constant",
								"colorMode": 0
							}
						},
						{
							"type": "polygon",
							"name": "RingQuad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 1,
							"scaleY": 1,
							"rotationX": 90,
							"rotationZ": 135,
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
									"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
								}
							]
						}
					]
				},
				{
					"type": "object",
					"name": "Orbiters",
					"x": 0,
					"y": 0,
					"z": 1.2,
					"children": [
						{
							"type": "curve",
							"name": "rotation:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 3, "value": -1.5, "mode": 2 }
							]
						},
						{
							"type": "object",
							"name": "Orb_Red",
							"x": 1.6,
							"y": 0,
							"z": 0,
							"children": [
								{
									"type": "curve",
									"name": "position:z",
									"keys": [
										{ "time": 0, "value": -0.3, "mode": 2 },
										{ "time": 0.75, "value": 0.3, "mode": 2 },
										{ "time": 1.5, "value": -0.3, "mode": 2 },
										{ "time": 2.25, "value": 0.3, "mode": 2 },
										{ "time": 3, "value": -0.3, "mode": 2 }
									]
								},
								{
									"type": "curve",
									"name": "scale",
									"keys": [
										{ "time": 0, "value": 0, "mode": 2 },
										{ "time": 0.5, "value": 0.5, "mode": 2 },
										{ "time": 2.6, "value": 0.5, "mode": 2 },
										{ "time": 3, "value": 0, "mode": 2 }
									]
								},
								{
									"type": "fxgradient",
									"name": "color",
									"data": {
										"stops": [
											{ "position": 0, "color": -50384 },
											{ "position": 1.5, "color": -12877057 },
											{ "position": 3, "color": -50384 }
										],
										"resolution": 64,
										"isVertical": false,
										"interpolation": "Linear",
										"colorMode": 1
									}
								},
								{
									"type": "polygon",
									"name": "OrbQuad",
									"kind": 0,
									"args": [ 0 ],
									"scaleX": 0.8,
									"scaleY": 0.8,
									"rotationX": 90,
									"rotationZ": 135,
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
											"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
										}
									]
								}
							]
						},
						{
							"type": "object",
							"name": "Orb_Green",
							"x": -0.7999999999999997,
							"y": 1.385640646055102,
							"z": 0,
							"children": [
								{
									"type": "curve",
									"name": "position:z",
									"keys": [
										{ "time": 0, "value": -0.3, "mode": 2 },
										{ "time": 0.75, "value": 0.3, "mode": 2 },
										{ "time": 1.5, "value": -0.3, "mode": 2 },
										{ "time": 2.25, "value": 0.3, "mode": 2 },
										{ "time": 3, "value": -0.3, "mode": 2 }
									]
								},
								{
									"type": "curve",
									"name": "scale",
									"keys": [
										{ "time": 0, "value": 0, "mode": 2 },
										{ "time": 0.65, "value": 0.5, "mode": 2 },
										{ "time": 2.6, "value": 0.5, "mode": 2 },
										{ "time": 3, "value": 0, "mode": 2 }
									]
								},
								{
									"type": "fxgradient",
									"name": "color",
									"data": {
										"stops": [
											{ "position": 0, "color": -13315175 },
											{ "position": 1.5, "color": -680437 },
											{ "position": 3, "color": -13315175 }
										],
										"resolution": 64,
										"isVertical": false,
										"interpolation": "Linear",
										"colorMode": 2
									}
								},
								{
									"type": "polygon",
									"name": "OrbQuad",
									"kind": 0,
									"args": [ 0 ],
									"scaleX": 0.8,
									"scaleY": 0.8,
									"rotationX": 90,
									"rotationZ": 135,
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
											"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
										}
									]
								}
							]
						},
						{
							"type": "object",
							"name": "Orb_Blue",
							"x": -0.8000000000000007,
							"y": -1.3856406460551016,
							"z": 0,
							"children": [
								{
									"type": "curve",
									"name": "position:z",
									"keys": [
										{ "time": 0, "value": -0.3, "mode": 2 },
										{ "time": 0.75, "value": 0.3, "mode": 2 },
										{ "time": 1.5, "value": -0.3, "mode": 2 },
										{ "time": 2.25, "value": 0.3, "mode": 2 },
										{ "time": 3, "value": -0.3, "mode": 2 }
									]
								},
								{
									"type": "curve",
									"name": "scale",
									"keys": [
										{ "time": 0, "value": 0, "mode": 2 },
										{ "time": 0.8, "value": 0.5, "mode": 2 },
										{ "time": 2.6, "value": 0.5, "mode": 2 },
										{ "time": 3, "value": 0, "mode": 2 }
									]
								},
								{
									"type": "fxgradient",
									"name": "color",
									"data": {
										"stops": [
											{ "position": 0, "color": -10443270 },
											{ "position": 1.5, "color": -1541639 },
											{ "position": 3, "color": -10443270 }
										],
										"resolution": 64,
										"isVertical": false,
										"interpolation": "Linear",
										"colorMode": 1
									}
								},
								{
									"type": "polygon",
									"name": "OrbQuad",
									"kind": 0,
									"args": [ 0 ],
									"scaleX": 0.8,
									"scaleY": 0.8,
									"rotationX": 90,
									"rotationZ": 135,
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
					"name": "Glow",
					"x": 0,
					"y": 0,
					"z": 2.4,
					"children": [
						{
							"type": "polygon",
							"name": "GlowQuad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 1.4,
							"scaleY": 1.4,
							"rotationX": 90,
							"rotationZ": 135,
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
											"name": "alpha",
											"keys": [
												{ "time": 0, "value": 0, "mode": 2 },
												{ "time": 0.45, "value": 1, "mode": 2 },
												{ "time": 2, "value": 0.6, "mode": 2 },
												{ "time": 2.8, "value": 0, "mode": 2 }
											]
										},
										{
											"type": "curve",
											"name": "UVOffset:x",
											"keys": [
												{ "time": 0, "value": 0, "mode": 2 },
												{ "time": 3, "value": 1.5, "mode": 2 }
											]
										},
										{
											"type": "curve",
											"name": "UVOffset:y",
											"keys": [
												{ "time": 0, "value": 0, "mode": 2 },
												{ "time": 3, "value": -0.8, "mode": 2 }
											]
										},
										{
											"type": "fxgradient",
											"name": "color",
											"data": {
												"stops": [
													{ "position": 0, "color": -5720 },
													{ "position": 1.25, "color": -24765 },
													{ "position": 2.5, "color": -2136451593 }
												],
												"resolution": 64,
												"isVertical": false,
												"interpolation": "Linear",
												"colorMode": 0
											}
										}
									]
								}
							]
						}
					]
				},
				{
					"type": "light",
					"name": "FlashLight",
					"kind": "Point",
					"x": 0,
					"y": 0,
					"z": 1.5,
					"color": 16777215,
					"power": 4,
					"range": 4,
					"size": 0.3,
					"zNear": 0.2,
					"children": [
						{
							"type": "curve",
							"name": "power",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 0.45, "value": 8, "mode": 2 },
								{ "time": 1.25, "value": 3, "mode": 2 },
								{ "time": 1.4, "value": 10, "mode": 2 },
								{ "time": 2.2, "value": 0, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "range",
							"keys": [
								{ "time": 0, "value": 2, "mode": 2 },
								{ "time": 1.25, "value": 5, "mode": 2 }
							]
						},
						{
							"type": "fxgradient",
							"name": "color",
							"data": {
								"stops": [
									{ "position": 0, "color": -11654 },
									{ "position": 1.25, "color": -1 },
									{ "position": 2.2, "color": -42454 }
								],
								"resolution": 64,
								"isVertical": false,
								"interpolation": "Linear",
								"colorMode": 0
							}
						}
					]
				},
				{
					"type": "emitter",
					"name": "Embers",
					"props": {
						"alignMode": "Screen",
						"emitRate": 25,
						"maxCount": 60,
						"lifeTime": 1.2,
						"instScale": 0.25,
						"emitShape": "Sphere",
						"emitRad1": 0.6,
						"instStartSpeed": 1.2,
						"useRandomColor": true,
						"randomColor1": [ 1, 0.55, 0.1, 1 ],
						"randomColor2": [ 1, 0.15, 0.1, 1 ]
					},
					"x": 0,
					"y": 0,
					"z": 1.2,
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
							"type": "curve",
							"name": "emitRate",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 0.45, "value": 60, "mode": 2 },
								{ "time": 1.6, "value": 20, "mode": 2 },
								{ "time": 2.6, "value": 0, "mode": 2 }
							]
						}
					]
				}
			]
		}
	]
}
