{
	"type": "fx",
	"duration": 2,
	"cullingRadius": 1.9,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"z": 0,
			"rotationZ": -45,
			"children": [
				{
					"type": "emitter",
					"name": "F0_NoShader",
					"x": -1.5,
					"z": 1.4,
					"props": { "alignMode": "Screen", "emitShape": "Cone", "emitAngle": 0, "emitRate": 5, "maxCount": 20, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.4, "instSpeed": [ 1.5, 0, 0 ] },
					"children": [
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/Gradient_Radial.png" }
					]
				},
				{
					"type": "emitter",
					"name": "F1_Fade_1_0",
					"x": -1.5,
					"z": 0.7,
					"props": { "alignMode": "Screen", "emitShape": "Cone", "emitAngle": 0, "emitRate": 5, "maxCount": 20, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.4, "instSpeed": [ 1.5, 0, 0 ] },
					"children": [
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/Gradient_Radial.png" },
						{
							"type": "shader",
							"name": "AlphaMult",
							"source": "h3d.shader.AlphaMult",
							"isInstance": true,
							"props": { "alpha": 1 },
							"children": [
								{ "type": "curve", "name": "alpha", "keys": [ { "time": 0, "value": 1, "mode": 2 }, { "time": 1, "value": 0, "mode": 2 } ] }
							]
						}
					]
				},
				{
					"type": "emitter",
					"name": "F2_InOut_TimesK",
					"x": -1.5,
					"z": 0,
					"props": { "alignMode": "Screen", "emitShape": "Cone", "emitAngle": 0, "emitRate": 5, "maxCount": 20, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.4, "instSpeed": [ 1.5, 0, 0 ] },
					"children": [
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/Gradient_Radial.png" },
						{
							"type": "shader",
							"name": "AlphaMult",
							"source": "h3d.shader.AlphaMult",
							"isInstance": true,
							"props": { "alpha": 0.6 },
							"children": [
								{ "type": "curve", "name": "alpha", "keys": [ { "time": 0, "value": 0 }, { "time": 0.25, "value": 1 }, { "time": 1, "value": 0 } ] }
							]
						}
					]
				},
				{
					"type": "emitter",
					"name": "F3_StepsOnTemplate",
					"x": -1.5,
					"z": -0.7,
					"props": { "alignMode": "Screen", "emitShape": "Cone", "emitAngle": 0, "emitRate": 5, "maxCount": 20, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.4, "instSpeed": [ 1.5, 0, 0 ] },
					"children": [
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"children": [
								{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/Gradient_Radial.png" },
								{
									"type": "shader",
									"name": "AlphaMult",
									"source": "h3d.shader.AlphaMult",
									"isInstance": true,
									"props": { "alpha": 1 },
									"children": [
										{ "type": "curve", "name": "alpha", "keys": [ { "time": 0, "value": 1, "mode": 3 }, { "time": 0.34, "value": 0.6, "mode": 3 }, { "time": 0.67, "value": 0.2, "mode": 3 } ] }
									]
								}
							]
						}
					]
				},
				{
					"type": "emitter",
					"name": "F4_ConstantNoCurve",
					"x": -1.5,
					"z": -1.4,
					"props": { "alignMode": "Screen", "emitShape": "Cone", "emitAngle": 0, "emitRate": 5, "maxCount": 20, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.4, "instSpeed": [ 1.5, 0, 0 ] },
					"children": [
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/Gradient_Radial.png" },
						{
							"type": "shader",
							"name": "AlphaMult",
							"source": "h3d.shader.AlphaMult",
							"isInstance": true,
							"props": { "alpha": 0.3 }
						}
					]
				}
			]
		}
	]
}
