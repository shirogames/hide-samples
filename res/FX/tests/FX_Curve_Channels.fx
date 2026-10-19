{
	"type": "fx",
	"duration": 1,
	"cullingRadius": 3.25,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{
					"type": "object",
					"name": "RotationUniform",
					"x": 0.84,
					"y": -3.24,
					"z": 1.7,
					"children": [
						{
							"type": "curve",
							"name": "rotation",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 1, "value": 0.5, "mode": 2 }
							]
						},
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"x": 0.4,
							"scaleX": 0.9,
							"scaleY": 0.45,
							"rotationX": 90,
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
					"type": "lookAt",
					"name": "LookAtUniformScale",
					"lockAxis": [ 0, 0, 0 ],
					"x": -0.18,
					"y": -2.22,
					"z": 1.7,
					"children": [
						{
							"type": "curve",
							"name": "scale",
							"keys": [
								{ "time": 0, "value": 0.3, "mode": 2 },
								{ "time": 1, "value": 1.2, "mode": 2 }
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
					"name": "PositionXYZ",
					"x": -1.2,
					"y": -1.2,
					"z": 1.7,
					"children": [
						{
							"type": "curve",
							"name": "position:x",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 1, "value": 0.5, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "position:y",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 1, "value": -0.5, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "position:z",
							"keyMode": 0,
							"keys": [
								{ "time": 0, "value": 0, "prevHandle": { "dv": 0, "dt": -0.3 }, "nextHandle": { "dv": 0, "dt": 0.3 } },
								{ "time": 1, "value": 1, "prevHandle": { "dv": 0, "dt": -0.3 }, "nextHandle": { "dv": 0, "dt": 0.3 } }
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
					"name": "LocalPositionUnderRotation",
					"x": -2.22,
					"y": -0.18,
					"z": 1.7,
					"rotationZ": 135,
					"children": [
						{
							"type": "curve",
							"name": "localPosition:x",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 1, "value": 1, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "position:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 1, "value": 0.5, "mode": 2 }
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
					"name": "RotationZ",
					"x": -3.24,
					"y": 0.84,
					"z": 1.7,
					"children": [
						{
							"type": "curve",
							"name": "rotation:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 1, "value": 1, "mode": 2 }
							]
						},
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"x": 0.4,
							"scaleX": 0.9,
							"scaleY": 0.45,
							"rotationX": 90,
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
					"name": "AllChannelsAtOnce",
					"x": 1.53,
					"y": -1.53,
					"children": [
						{
							"type": "curve",
							"name": "position:z",
							"keys": [
								{ "time": 0, "value": -0.4, "mode": 2 },
								{ "time": 1, "value": 0.4, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "rotation:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 1, "value": 0.5, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "scale",
							"keys": [
								{ "time": 0, "value": 1.2, "mode": 2 },
								{ "time": 1, "value": 0.4, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "visibility",
							"keys": [
								{ "time": 0, "value": 1, "mode": 2 },
								{ "time": 1, "value": 0.2, "mode": 2 }
							]
						},
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"x": 0.4,
							"scaleX": 0.9,
							"scaleY": 0.45,
							"rotationX": 90,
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
					"name": "LocalRotationY",
					"x": 0.51,
					"y": -0.51,
					"rotationZ": 30,
					"children": [
						{
							"type": "curve",
							"name": "localRotation:y",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 1, "value": 1, "mode": 2 }
							]
						},
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"x": 0.4,
							"scaleX": 0.9,
							"scaleY": 0.45,
							"rotationX": 90,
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
					"name": "ScaleUniform",
					"x": -0.51,
					"y": 0.51,
					"children": [
						{
							"type": "curve",
							"name": "scale",
							"keyMode": 0,
							"keys": [
								{ "time": 0, "value": 0.2, "mode": 2 },
								{ "time": 0.5, "value": 1.4, "prevHandle": { "dv": -0.6, "dt": -0.25 }, "nextHandle": { "dv": 0.3, "dt": 0.25 } },
								{ "time": 1, "value": 0.2, "mode": 2 }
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
					"name": "ScaleXYZ",
					"x": -1.53,
					"y": 1.53,
					"children": [
						{
							"type": "curve",
							"name": "scale:x",
							"keys": [
								{ "time": 0, "value": 0.2, "mode": 2 },
								{ "time": 1, "value": 1.5, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "scale:z",
							"keys": [
								{ "time": 0, "value": 1.5, "mode": 2 },
								{ "time": 1, "value": 0.2, "mode": 2 }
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
					"name": "Visibility",
					"x": 2.905,
					"y": -0.155,
					"z": -1.95,
					"children": [
						{
							"type": "curve",
							"name": "visibility",
							"keyMode": 3,
							"keys": [
								{ "time": 0, "value": 1, "mode": 3 },
								{ "time": 0.25, "value": 0, "mode": 3 },
								{ "time": 0.5, "value": 1, "mode": 3 },
								{ "time": 0.75, "value": 0, "mode": 3 },
								{ "time": 1, "value": 1, "mode": 3 }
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
					"name": "ColorHSL",
					"x": 1.885,
					"y": 0.865,
					"z": -1.95,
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
								{ "time": 0, "value": 0.4, "mode": 2 },
								{ "time": 1, "value": 1, "mode": 2 }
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
					"name": "ColorAlphaOnly",
					"x": 0.865,
					"y": 1.885,
					"z": -1.95,
					"children": [
						{
							"type": "curve",
							"name": "color:a",
							"keys": [
								{ "time": 0, "value": 1, "mode": 2 },
								{ "time": 1, "value": 0, "mode": 2 }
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
					"name": "ColorRGBA",
					"x": -0.155,
					"y": 2.905,
					"z": -1.95,
					"children": [
						{
							"type": "curve",
							"name": "color:r",
							"keys": [
								{ "time": 0, "value": 1, "mode": 2 },
								{ "time": 1, "value": 0, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "color:g",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 1, "value": 1, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "color:b",
							"keys": [
								{ "time": 0, "value": 0.2, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "color:a",
							"keys": [
								{ "time": 0, "value": 1, "mode": 2 },
								{ "time": 1, "value": 0.3, "mode": 2 }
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
				}
			]
		}
	]
}
