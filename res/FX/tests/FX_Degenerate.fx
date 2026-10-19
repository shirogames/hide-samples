{
	"type": "fx",
	"duration": 2,
	"cullingRadius": 2.68,
	"cullingDistance": 500,
	"source": "tests/FX_SubFX_Child.fx",
	"blendFactor": 1,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"x": 0.168,
			"y": -1.539,
			"z": 0.97,
			"children": [
				{
					"type": "object",
					"name": "EmptyObject",
					"x": -3.75,
					"y": -0.25
				},
				{
					"type": "emitter",
					"name": "emitter",
					"props": {
						"alignMode": "Screen",
						"emitRate": 20,
						"maxCount": 0,
						"lifeTime": 1,
						"instScale": 0.6
					},
					"x": -2,
					"y": -2,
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
					"name": "emitter",
					"props": {
						"alignMode": "Screen",
						"emitRate": 0,
						"maxCount": 40,
						"lifeTime": 1,
						"instScale": 0.6
					},
					"x": -0.25,
					"y": -3.75,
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
					"name": "emitter",
					"props": {
						"alignMode": "Screen",
						"emitRate": 20,
						"maxCount": 40,
						"lifeTime": 0,
						"instScale": 0.6
					},
					"x": -1.75,
					"y": 1.75,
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
					"name": "NoTemplate",
					"props": {
						"alignMode": "Screen",
						"emitRate": 8,
						"maxCount": 40,
						"lifeTime": 1,
						"instScale": 0.6
					},
					"x": 0,
					"y": 0
				},
				{
					"type": "emitter",
					"name": "EditorOnlyEmitter",
					"editorOnly": true,
					"props": {
						"alignMode": "Screen",
						"emitRate": 40,
						"maxCount": 80,
						"lifeTime": 1,
						"instScale": 0.6
					},
					"x": 1.75,
					"y": -1.75,
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						}
					]
				},
				{
					"type": "object",
					"name": "CurveBeyondDuration",
					"x": 0.25,
					"y": 3.75,
					"children": [
						{
							"type": "curve",
							"name": "position:z",
							"keys": [
								{ "time": 0, "value": -1, "mode": 2 },
								{ "time": 10, "value": 9, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "unknownChannel",
							"keys": [
								{ "time": 0, "value": 5, "mode": 2 },
								{ "time": 1, "value": 5, "mode": 2 }
							]
						},
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"rotationX": 45,
							"rotationZ": 135,
							"scaleX": 1.6,
							"scaleY": 1.6,
							"scaleZ": 1.6,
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
					"name": "BrokenReferences",
					"x": 2,
					"y": 2,
					"children": [
						{
							"type": "curve",
							"name": "position:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 1, "value": 1, "mode": 2 }
							],
							"blendMode": 3,
							"blendParam": "FXRoot.DoesNotExist"
						},
						{
							"type": "curve",
							"name": "scale",
							"keys": [
								{ "time": 0, "value": 1, "mode": 2 },
								{ "time": 1, "value": 0.3, "mode": 2 }
							],
							"remapPath": "$param.Undeclared"
						},
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"rotationX": 45,
							"rotationZ": 135,
							"scaleX": 1.6,
							"scaleY": 1.6,
							"scaleZ": 1.6,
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
