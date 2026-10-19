{
	"type": "fx",
	"duration": 2,
	"cullingRadius": 2.8,
	"z": 0.5,
	"rotationZ": 15,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{
					"type": "object",
					"name": "Nested",
					"x": 0.05,
					"y": -1.93,
					"z": 0.92,
					"scaleX": 1.4,
					"scaleY": 1.4,
					"scaleZ": 1.4,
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
							"type": "object",
							"name": "Inner",
							"x": 0.35,
							"children": [
								{
									"type": "curve",
									"name": "position:z",
									"keys": [
										{ "time": 0, "value": -0.3, "mode": 2 },
										{ "time": 2, "value": 0.3, "mode": 2 }
									]
								},
								{
									"type": "lookAt",
									"name": "lookAt",
									"lockAxis": [ 0, 0, 0 ],
									"children": [
										{
											"type": "polygon",
											"name": "quad",
											"kind": 0,
											"args": [ 0 ],
											"scaleX": 1.3,
											"scaleY": 0.6,
											"rotationY": 90,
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
				},
				{
					"type": "object",
					"name": "DisabledSubtree",
					"enabled": false,
					"x": 1.65,
					"y": -1.01,
					"z": -0.92,
					"children": [
						{
							"type": "emitter",
							"name": "shouldNotEmit",
							"props": { "alignMode": "Screen", "emitRate": 40, "maxCount": 80, "lifeTime": 2, "instScale": 0.5 },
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
					"name": "EditorOnlySubtree",
					"editorOnly": true,
					"x": -0.05,
					"y": 1.93,
					"z": -0.92,
					"children": [
						{
							"type": "polygon",
							"name": "quad",
							"kind": 1,
							"args": [ 20, 360, 0, 2 ],
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
									"diffuseMap": "Textures/Alphas/Gradient_Cyl.jpg"
								}
							]
						}
					]
				},
				{
					"type": "billboard",
					"name": "billboard",
					"x": -1.65,
					"y": 1.01,
					"z": 0.92,
					"children": [
						{
							"type": "curve",
							"name": "scale",
							"keys": [
								{ "time": 0, "value": 0.8, "mode": 2 },
								{ "time": 2, "value": 2.6, "mode": 2 }
							]
						},
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"rotationX": 90,
							"rotationZ": 90,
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
					"name": "LoopWindowEmitter",
					"props": {
						"alignMode": "Screen",
						"emitRate": 60,
						"maxCount": 80,
						"lifeTime": 0.8,
						"instScale": 0.45,
						"emitShape": "Sphere",
						"emitRad1": 0.8,
						"simulationSpace": "World",
						"instStartWorldSpeed": [ 0, 0, 1.4 ]
					},
					"x": 0.92,
					"y": 0.53,
					"z": -1.06,
					"children": [
						{
							"type": "curve",
							"name": "emitRate",
							"keys": [
								{ "time": 0, "value": 1, "mode": 2 },
								{ "time": 2, "value": 0, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "instScale",
							"enabled": false,
							"keys": [
								{ "time": 0, "value": 3, "mode": 2 },
								{ "time": 2, "value": 3, "mode": 2 }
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
					"type": "event",
					"name": "loop",
					"time": 0.6,
					"duration": 0.5
				},
				{
					"type": "event",
					"name": "end",
					"time": 1.6
				}
			]
		}
	]
}
