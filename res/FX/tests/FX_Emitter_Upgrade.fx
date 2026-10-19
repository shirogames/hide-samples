{
	"type": "fx",
	"duration": 2,
	"cullingRadius": 3,
	"parameters": [
		{ "color": 14622752, "def": 0.7, "name": "Size", "type": "TBlend" }
	],
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"z": -0.6,
			"rotationZ": -45,
			"children": [
				{
					"type": "emitter",
					"name": "ShaderFloatTimesK",
					"x": -1.6,
					"z": 1.6,
					"props": { "alignMode": "Screen", "emitShape": "Sphere", "emitRate": 12, "maxCount": 30, "lifeTime": 1.5, "lifeTimeRand": 0.3, "warmUpTime": 1, "instScale": 0.6, "instSpeed": [ 0, 0, 0.4 ] },
					"children": [
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"children": [
								{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } }, "diffuseMap": "Textures/Alphas/Gradient_Radial.png" },
								{
									"type": "shader",
									"name": "MaskColorAlpha",
									"source": "hrt.shader.MaskColorAlpha",
									"isInstance": true,
									"props": { "MULTIPLY": true, "color": [ 1, 0.6, 0.3, 1 ], "mask": "Textures/Alphas/Caustic.png", "UVOffset": [ 0, 0 ], "UVScale": [ 2, 3 ], "alpha": 0.6 },
									"children": [
										{ "type": "curve", "name": "alpha", "keys": [ { "time": 0, "value": 0, "mode": 2 }, { "time": 0.3, "value": 1, "mode": 2 }, { "time": 1, "value": 0.2, "mode": 2 } ] },
										{ "type": "curve", "name": "UVScale:x", "keys": [ { "time": 0, "value": 1, "mode": 2 }, { "time": 1, "value": 4, "mode": 2 } ] }
									]
								}
							]
						}
					]
				},
				{
					"type": "emitter",
					"name": "SameNamedCurves",
					"x": 0,
					"z": 1.6,
					"props": { "alignMode": "Screen", "emitShape": "Sphere", "emitRad1": 0.3, "emitRate": 8, "maxCount": 20, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.5, "instSpeed": [ 0.5, 0, 0 ] },
					"children": [
						{ "type": "curve", "name": "instScale", "enabled": false, "keys": [ { "time": 0, "value": 3, "mode": 2 }, { "time": 1, "value": 3, "mode": 2 } ] },
						{ "type": "curve", "name": "instScale", "keys": [ { "time": 0, "value": 0.2, "mode": 2 }, { "time": 1, "value": 1, "mode": 2 } ] },
						{ "type": "curve", "name": "instRotation:z", "keys": [ { "time": 0, "value": 0, "mode": 2 }, { "time": 1, "value": 360, "mode": 2 } ] },
						{ "type": "curve", "name": "instRotation:z", "keys": [ { "time": 0, "value": 0, "mode": 2 }, { "time": 1, "value": -90, "mode": 2 } ] },
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/a.png" }
					]
				},
				{
					"type": "emitter",
					"name": "RandomBlendKeepsItsSlots",
					"x": 1.6,
					"z": 1.6,
					"props": { "alignMode": "Screen", "emitShape": "Sphere", "emitRad1": 0.2, "emitRate": 10, "maxCount": 25, "lifeTime": 1.5, "warmUpTime": 1.5, "instScale": 0.4,
						"instRotation": [ 0, 0, 30 ], "instRotation_rand": [ 0, 0, 45 ], "instStartSpeed": [ 0, 0, 0.3 ], "instStartSpeed_rand": [ 0.6, 0.6, 0.3 ] },
					"children": [
						{ "type": "curve", "name": "instRotation:z", "blendMode": 2, "keys": [ { "time": 0, "value": 0, "mode": 2 } ], "children": [
							{ "type": "curve", "name": "0", "keys": [ { "time": 0, "value": 0, "mode": 2 }, { "time": 1, "value": -180, "mode": 2 } ] },
							{ "type": "curve", "name": "1", "keys": [ { "time": 0, "value": 0, "mode": 2 }, { "time": 1, "value": 180, "mode": 2 } ] }
						] },
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/a.png" }
					]
				},
				{
					"type": "emitter",
					"name": "StartSpeedRandomBlendTrack",
					"x": -1.6,
					"z": 0,
					"props": { "alignMode": "Screen", "emitShape": "Sphere", "emitRad1": 0.1, "emitRate": 15, "maxCount": 40, "lifeTime": 1.2, "instScale": 0.25,
						"instStartSpeed": [ 1, 0, 0 ], "instStartSpeed_rand": [ 0, 0.3, 0 ] },
					"children": [
						{ "type": "curve", "name": "instStartSpeed:x", "blendMode": 2, "keys": [ { "time": 0, "value": 0, "mode": 2 } ], "children": [
							{ "type": "curve", "name": "0", "keys": [ { "time": 0, "value": 0.2, "mode": 2 }, { "time": 2, "value": 1.5, "mode": 2 } ] },
							{ "type": "curve", "name": "1", "keys": [ { "time": 0, "value": 1.5, "mode": 2 }, { "time": 2, "value": 0.2, "mode": 2 } ] }
						] },
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/a.png" }
					]
				},
				{
					"type": "emitter",
					"name": "NegativeLifeTimeRand",
					"x": 0,
					"z": 0,
					"props": { "alignMode": "Screen", "emitShape": "Sphere", "emitRad1": 0.2, "emitRate": 12, "maxCount": 30, "lifeTime": 1, "lifeTimeRand": -0.45, "warmUpTime": 1, "instScale": 0.3,
						"instSpeed": [ 0, 0, 1 ] },
					"children": [
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/a.png" }
					]
				},
				{
					"type": "emitter",
					"name": "ScaleBlendOnParam",
					"x": 1.6,
					"z": 0,
					"props": { "alignMode": "Screen", "emitShape": "Sphere", "emitRad1": 0.3, "emitRate": 8, "maxCount": 20, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.4, "instScale_rand": 0.2,
						"instSpeed": [ 0.3, 0, 0 ], "instSpeed_rand": [ 0.2, 0, 0 ] },
					"children": [
						{ "type": "curve", "name": "instScale", "blendMode": 1, "blendParam": "Size", "keys": [ { "time": 0, "value": 0, "mode": 2 } ], "children": [
							{ "type": "curve", "name": "0", "keys": [ { "time": 0, "value": 0.2, "mode": 2 }, { "time": 1, "value": 1, "mode": 2 } ] },
							{ "type": "curve", "name": "1", "keys": [ { "time": 0, "value": 1, "mode": 2 }, { "time": 1, "value": 0.2, "mode": 2 } ] }
						] },
						{ "type": "curve", "name": "instSpeed:x", "remapPath": "$param.Size", "keys": [ { "time": 0, "value": 0, "mode": 2 }, { "time": 1, "value": 2, "mode": 2 } ] },
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/a.png" }
					]
				},
				{
					"type": "emitter",
					"name": "AdditiveOffsetAndPivot",
					"x": -1.6,
					"z": -1.6,
					"props": { "alignMode": "Screen", "emitShape": "Sphere", "emitRad1": 0.1, "emitRate": 6, "maxCount": 15, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.3,
						"instOffset": [ 0, 0, 0.2 ], "instOffset_rand": [ 0, 0, 0.15 ], "instPivot": [ 0.2, 0, 0 ], "instSpeed": [ 0.4, 0, 0 ] },
					"children": [
						{ "type": "curve", "name": "instOffset:z", "keys": [ { "time": 0, "value": 0, "mode": 2 }, { "time": 1, "value": 0.6, "mode": 2 } ] },
						{ "type": "curve", "name": "instPivot:x", "keys": [ { "time": 0, "value": 0, "mode": 2 }, { "time": 1, "value": 0.2, "mode": 2 } ] },
						{ "type": "curve", "name": "instRotation:z", "keys": [ { "time": 0, "value": 0, "mode": 2 }, { "time": 1, "value": 360, "mode": 2 } ] },
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/a.png" }
					]
				},
				{
					"type": "emitter",
					"name": "OrbitAndScaleMultipliers",
					"x": 0,
					"z": -1.6,
					"props": { "alignMode": "Screen", "emitShape": "Cylinder", "emitRad1": 0.8, "emitRad2": 0.8, "emitSurface": true, "emitAngle": 360, "emitRate": 10, "maxCount": 25, "lifeTime": 2, "instScale": 0.3,
						"instOrbitSpeed": [ 0, 0, 2 ], "instOrbitSpeed_rand": [ 0, 0, 1 ], "instOrbitSpeedOverTime": 1.5, "instScaleOverTime": 0.8 },
					"children": [
						{ "type": "curve", "name": "instOrbitSpeedOverTime", "keys": [ { "time": 0, "value": 1, "mode": 2 }, { "time": 2, "value": -1, "mode": 2 } ] },
						{ "type": "curve", "name": "instScaleOverTime", "keys": [ { "time": 0, "value": 0.5, "mode": 2 }, { "time": 2, "value": 1.5, "mode": 2 } ] },
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/a.png" }
					]
				},
				{
					"type": "emitter",
					"name": "RandomAmountCurve",
					"x": 1.6,
					"z": -1.6,
					"props": { "alignMode": "Screen", "emitShape": "Sphere", "emitRad1": 0.1, "emitRate": 8, "maxCount": 20, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.3,
						"instSpeed": [ 0, 0, 0 ], "instSpeed_rand": [ 0.8, 0.8, 0 ] },
					"children": [
						{ "type": "curve", "name": "instSpeed:x:rand", "keys": [ { "time": 0, "value": 0, "mode": 2 }, { "time": 1, "value": 1, "mode": 2 } ] },
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/a.png" }
					]
				}
			]
		}
	]
}
