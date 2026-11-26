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
					"name": "Linear_RGB",
					"x": -1.02,
					"y": 1.02,
					"z": 1.3,
					"children": [
						{
							"type": "fxgradient",
							"name": "color",
							"data": {
								"stops": [
									{ "position": 0, "color": -65536 },
									{ "position": 0.5, "color": -16711936 },
									{ "position": 1, "color": -16776961 }
								],
								"resolution": 64,
								"isVertical": false,
								"interpolation": "Linear",
								"colorMode": 0
							}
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
					"name": "Constant",
					"x": 0,
					"y": 0,
					"z": 1.3,
					"children": [
						{
							"type": "fxgradient",
							"name": "color",
							"data": {
								"stops": [
									{ "position": 0, "color": -65536 },
									{ "position": 0.5, "color": -16711936 },
									{ "position": 1, "color": -16776961 }
								],
								"resolution": 64,
								"isVertical": false,
								"interpolation": "Constant",
								"colorMode": 0
							}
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
					"name": "Cubic",
					"x": 1.02,
					"y": -1.02,
					"z": 1.3,
					"children": [
						{
							"type": "fxgradient",
							"name": "color",
							"data": {
								"stops": [
									{ "position": 0, "color": -65536 },
									{ "position": 0.5, "color": -16711936 },
									{ "position": 1, "color": -16776961 }
								],
								"resolution": 64,
								"isVertical": false,
								"interpolation": "Cubic",
								"colorMode": 0
							}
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
					"name": "Alpha_FadeOut",
					"x": -1.02,
					"y": 1.02,
					"z": 0,
					"children": [
						{
							"type": "fxgradient",
							"name": "color",
							"data": {
								"stops": [
									{ "position": 0, "color": -1 },
									{ "position": 1, "color": 16777215 }
								],
								"resolution": 64,
								"isVertical": false,
								"interpolation": "Linear",
								"colorMode": 0
							}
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
					"name": "Stops_Past_Duration",
					"x": 0,
					"y": 0,
					"z": 0,
					"children": [
						{
							"type": "fxgradient",
							"name": "color",
							"data": {
								"stops": [
									{ "position": 0.5, "color": -65536 },
									{ "position": 2, "color": -16776961 }
								],
								"resolution": 64,
								"isVertical": false,
								"interpolation": "Linear",
								"colorMode": 0
							}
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
					"name": "Single_Stop",
					"x": 1.02,
					"y": -1.02,
					"z": 0,
					"children": [
						{
							"type": "fxgradient",
							"name": "color",
							"data": {
								"stops": [
									{ "position": 0.3, "color": -256 }
								],
								"resolution": 64,
								"isVertical": false,
								"interpolation": "Linear",
								"colorMode": 0
							}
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
					"name": "Gradient_Wins_Over_Alpha",
					"x": -1.02,
					"y": 1.02,
					"z": -1.3,
					"children": [
						{
							"type": "fxgradient",
							"name": "color",
							"data": {
								"stops": [
									{ "position": 0, "color": -65536 },
									{ "position": 1, "color": -16776961 }
								],
								"resolution": 64,
								"isVertical": false,
								"interpolation": "Linear",
								"colorMode": 0
							}
						},
						{
							"type": "curve",
							"name": "color:a",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 }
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
					"name": "HSV_Hue_Turn",
					"x": 0,
					"y": 0,
					"z": -1.3,
					"children": [
						{
							"type": "fxgradient",
							"name": "color",
							"data": {
								"stops": [
									{ "position": 0, "color": -65536 },
									{ "position": 1, "color": -16776961 }
								],
								"resolution": 64,
								"isVertical": false,
								"interpolation": "Linear",
								"colorMode": 1
							}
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
					"name": "Disabled_Gradient",
					"x": 1.02,
					"y": -1.02,
					"z": -1.3,
					"children": [
						{
							"type": "fxgradient",
							"name": "color",
							"data": {
								"stops": [
									{ "position": 0, "color": -65536 },
									{ "position": 1, "color": -16776961 }
								],
								"resolution": 64,
								"isVertical": false,
								"interpolation": "Linear",
								"colorMode": 0
							},
							"enabled": false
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
					"name": "Shader_Color_Param",
					"x": 2.04,
					"y": -2.04,
					"z": 1.3,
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
											"type": "fxgradient",
											"name": "color",
											"data": {
												"stops": [
													{ "position": 0, "color": -256 },
													{ "position": 1, "color": -2147483393 }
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
				}
			]
		}
	]
}
