{
	"type": "fx",
	"duration": 2,
	"cullingRadius": 6,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{
					"type": "object",
					"name": "Orbit",
					"children": [
						{
							"type": "curve",
							"name": "rotation:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 2, "value": 1, "mode": 2 }
							]
						},
						{
							"type": "lookAt",
							"name": "LookAt_Camera",
							"x": 3,
							"lockAxis": [ 0, 0, 0 ],
							"children": [
								{
									"type": "polygon",
									"name": "quad",
									"kind": 0,
									"args": [ 0 ],
									"scaleX": 1.6,
									"scaleY": 1.6,
									"rotationY": 90,
									"children": [
										{
											"type": "material",
											"name": "material",
											"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
											"diffuseMap": "Textures/Alphas/Spritesheet_2x2.png"
										}
									]
								}
							]
						},
						{
							"type": "lookAt",
							"name": "LookAt_LockZ",
							"x": -3,
							"lockAxis": [ 0, 0, 1 ],
							"children": [
								{
									"type": "polygon",
									"name": "quad",
									"kind": 0,
									"args": [ 0 ],
									"scaleX": 1.6,
									"scaleY": 1.6,
									"rotationY": 90,
									"children": [
										{
											"type": "material",
											"name": "material",
											"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
											"diffuseMap": "Textures/Alphas/Spritesheet_2x2.png"
										}
									]
								}
							]
						},
						{
							"type": "lookAt",
							"name": "LookAt_LockY",
							"y": 3,
							"lockAxis": [ 0, 1, 0 ],
							"children": [
								{
									"type": "polygon",
									"name": "quad",
									"kind": 0,
									"args": [ 0 ],
									"scaleX": 1.6,
									"scaleY": 1.6,
									"rotationY": 90,
									"children": [
										{
											"type": "material",
											"name": "material",
											"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
											"diffuseMap": "Textures/Alphas/Spritesheet_2x2.png"
										}
									]
								}
							]
						},
						{
							"type": "lookAt",
							"name": "LookAt_LockX",
							"y": -3,
							"lockAxis": [ 1, 0, 0 ],
							"children": [
								{
									"type": "polygon",
									"name": "quad",
									"kind": 0,
									"args": [ 0 ],
									"scaleX": 1.6,
									"scaleY": 1.6,
									"rotationY": 90,
									"children": [
										{
											"type": "material",
											"name": "material",
											"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
											"diffuseMap": "Textures/Alphas/Spritesheet_2x2.png"
										}
									]
								}
							]
						}
					]
				},
				{
					"type": "lookAt",
					"name": "LookAt_FaceTargetForward",
					"x": 3,
					"y": 3,
					"z": 2.6,
					"faceTargetForward": true,
					"lockAxis": [ 0, 0, 0 ],
					"children": [
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 1.6,
							"scaleY": 1.6,
							"rotationY": 90,
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
									"diffuseMap": "Textures/Alphas/Spritesheet_2x2.png"
								}
							]
						}
					]
				},
				{
					"type": "lookAt",
					"name": "LookAt_ConstantScreenSize",
					"x": -3,
					"y": 3,
					"z": 2.6,
					"scaleX": 0.05,
					"scaleY": 0.05,
					"scaleZ": 0.05,
					"constantScreenSize": true,
					"lockAxis": [ 0, 0, 0 ],
					"children": [
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 1.6,
							"scaleY": 1.6,
							"rotationY": 90,
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
									"diffuseMap": "Textures/Alphas/Spritesheet_2x2.png"
								}
							]
						}
					]
				},
				{
					"type": "lookAt",
					"name": "LookAt_ConstantScreenSize_LockZ",
					"x": 3,
					"y": -3,
					"z": 2.6,
					"scaleX": 0.05,
					"scaleY": 0.05,
					"scaleZ": 0.05,
					"constantScreenSize": true,
					"lockAxis": [ 0, 0, 1 ],
					"children": [
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 1.6,
							"scaleY": 1.6,
							"rotationY": 90,
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
									"diffuseMap": "Textures/Alphas/Spritesheet_2x2.png"
								}
							]
						}
					]
				},
				{
					"type": "lookAt",
					"name": "LookAt_Target",
					"x": -3,
					"y": -3,
					"z": 2.6,
					"target": "TargetMarker",
					"lockAxis": [ 0, 0, 0 ],
					"children": [
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 1.6,
							"scaleY": 1.6,
							"rotationY": 90,
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
									"diffuseMap": "Textures/Alphas/Spritesheet_2x2.png"
								}
							]
						}
					]
				},
				{
					"type": "object",
					"name": "TargetMarker",
					"z": 2.6,
					"children": [
						{
							"type": "curve",
							"name": "position:x",
							"keys": [
								{ "time": 0, "value": -3, "mode": 2 },
								{ "time": 2, "value": 3, "mode": 2 }
							]
						},
						{
							"type": "polygon",
							"name": "disc",
							"kind": 1,
							"args": [ 16, 360, 0, 1 ],
							"scaleX": 0.25,
							"scaleY": 0.25,
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
									"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
								}
							]
						}
					]
				},
				{
					"type": "lookAt",
					"name": "LookAt_WithEmitter",
					"z": -5.2,
					"lockAxis": [ 0, 0, 1 ],
					"children": [
						{
							"type": "emitter",
							"name": "emitter",
							"props": {
								"alignMode": "None",
								"emitRate": 20,
								"maxCount": 40,
								"lifeTime": 0.8,
								"instScale": 0.5,
								"instStretch": [ 2, 0.4, 1 ],
								"emitShape": "Cone",
								"emitAngle": 15,
								"emitOrientation": "Normal",
								"instStartSpeed": [ 2.5, 0, 0 ]
							},
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
									"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
								}
							]
						}
					]
				},
				{
					"type": "object",
					"name": "BillboardOrbit",
					"z": -2.8,
					"children": [
						{
							"type": "curve",
							"name": "rotation:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 2, "value": 1, "mode": 2 }
							]
						},
						{
							"type": "billboard",
							"name": "Billboard_Plain",
							"x": 3,
							"children": [
								{
									"type": "polygon",
									"name": "quad",
									"kind": 0,
									"args": [ 0 ],
									"scaleX": 1.6,
									"scaleY": 1.6,
									"rotationY": 90,
									"children": [
										{
											"type": "material",
											"name": "material",
											"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
											"diffuseMap": "Textures/Alphas/Spritesheet_2x2.png"
										}
									]
								}
							]
						},
						{
							"type": "billboard",
							"name": "Billboard_IsAbsolute",
							"x": -3,
							"IsAbsolute": true,
							"children": [
								{
									"type": "polygon",
									"name": "quad",
									"kind": 0,
									"args": [ 0 ],
									"scaleX": 1.6,
									"scaleY": 1.6,
									"rotationY": 90,
									"children": [
										{
											"type": "material",
											"name": "material",
											"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
											"diffuseMap": "Textures/Alphas/Spritesheet_2x2.png"
										}
									]
								}
							]
						},
						{
							"type": "billboard",
							"name": "Billboard_LockZ",
							"y": 3,
							"LockZ": true,
							"children": [
								{
									"type": "polygon",
									"name": "quad",
									"kind": 0,
									"args": [ 0 ],
									"scaleX": 1.6,
									"scaleY": 1.6,
									"rotationY": 90,
									"children": [
										{
											"type": "material",
											"name": "material",
											"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
											"diffuseMap": "Textures/Alphas/Spritesheet_2x2.png"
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
