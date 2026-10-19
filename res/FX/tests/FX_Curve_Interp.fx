{
	"type": "fx",
	"duration": 1,
	"cullingRadius": 3.4,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{
					"type": "object",
					"name": "Aligned",
					"x": 0.85,
					"y": -3.05,
					"z": 1.56,
					"children": [
						{
							"type": "curve",
							"name": "position:z",
							"keyMode": 0,
							"keys": [
								{ "time": 0, "value": -1, "prevHandle": { "dv": 0, "dt": -0.33 }, "nextHandle": { "dv": 0, "dt": 0.33 } },
								{ "time": 0.5, "value": 1, "prevHandle": { "dv": -0.8, "dt": -0.25 }, "nextHandle": { "dv": 0.8, "dt": 0.25 } },
								{ "time": 1, "value": -1, "prevHandle": { "dv": 0, "dt": -0.33 }, "nextHandle": { "dv": 0, "dt": 0.33 } }
							]
						},
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 1.3,
							"scaleY": 1.3,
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
					"name": "Free",
					"x": -0.45,
					"y": -1.75,
					"z": 1.56,
					"children": [
						{
							"type": "curve",
							"name": "position:z",
							"keyMode": 1,
							"keys": [
								{ "time": 0, "value": -1, "mode": 1, "prevHandle": { "dv": 0, "dt": -0.1 }, "nextHandle": { "dv": 1.5, "dt": 0.05 } },
								{ "time": 0.5, "value": 1, "mode": 1, "prevHandle": { "dv": 0, "dt": -0.45 }, "nextHandle": { "dv": -1.2, "dt": 0.4 } },
								{ "time": 1, "value": -1, "mode": 1, "prevHandle": { "dv": 0.2, "dt": -0.05 }, "nextHandle": { "dv": 0, "dt": 0.1 } }
							]
						},
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 1.3,
							"scaleY": 1.3,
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
					"name": "Linear",
					"x": -1.75,
					"y": -0.45,
					"z": 1.56,
					"children": [
						{
							"type": "curve",
							"name": "position:z",
							"keys": [
								{ "time": 0, "value": -1, "mode": 2 },
								{ "time": 0.5, "value": 1, "mode": 2 },
								{ "time": 1, "value": -1, "mode": 2 }
							]
						},
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 1.3,
							"scaleY": 1.3,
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
					"name": "Constant",
					"x": -3.05,
					"y": 0.85,
					"z": 1.56,
					"children": [
						{
							"type": "curve",
							"name": "position:z",
							"keyMode": 3,
							"keys": [
								{ "time": 0, "value": -1, "mode": 3 },
								{ "time": 0.25, "value": 0, "mode": 3 },
								{ "time": 0.5, "value": 1, "mode": 3 },
								{ "time": 0.75, "value": 0, "mode": 3 },
								{ "time": 1, "value": -1, "mode": 3 }
							]
						},
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 1.3,
							"scaleY": 1.3,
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
					"name": "MixedKeyModes",
					"x": 3.05,
					"y": -0.85,
					"z": -1.56,
					"children": [
						{
							"type": "curve",
							"name": "position:z",
							"keyMode": 0,
							"keys": [
								{ "time": 0, "value": -1, "mode": 2 },
								{ "time": 0.3, "value": 0.5, "mode": 3 },
								{ "time": 0.6, "value": 1, "prevHandle": { "dv": -0.5, "dt": -0.2 }, "nextHandle": { "dv": 0.3, "dt": 0.2 } },
								{ "time": 1, "value": -1, "mode": 2 }
							]
						},
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 1.3,
							"scaleY": 1.3,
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
					"name": "SingleKey",
					"x": 1.75,
					"y": 0.45,
					"z": -1.56,
					"children": [
						{
							"type": "curve",
							"name": "position:z",
							"keys": [
								{ "time": 0.4, "value": 0.75, "mode": 2 }
							]
						},
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 1.3,
							"scaleY": 1.3,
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
					"name": "Looped",
					"x": 0.45,
					"y": 1.75,
					"z": -1.56,
					"children": [
						{
							"type": "curve",
							"name": "position:z",
							"loop": true,
							"keys": [
								{ "time": 0, "value": -1, "mode": 2 },
								{ "time": 0.4, "value": 1, "mode": 2 }
							]
						},
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 1.3,
							"scaleY": 1.3,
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
					"name": "OverBakeDuration",
					"x": -0.85,
					"y": 3.05,
					"z": -1.56,
					"children": [
						{
							"type": "curve",
							"name": "position:z",
							"keyMode": 0,
							"keys": [
								{ "time": 0, "value": -1, "prevHandle": { "dv": 0, "dt": -0.5 }, "nextHandle": { "dv": 0, "dt": 0.5 } },
								{ "time": 1.6, "value": 1, "prevHandle": { "dv": -1, "dt": -0.8 }, "nextHandle": { "dv": 0, "dt": 0.5 } }
							]
						},
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 1.3,
							"scaleY": 1.3,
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
				}
			]
		}
	]
}
