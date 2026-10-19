{
	"type": "fx",
	"duration": 2,
	"cullingRadius": 2.4,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"z": -0.6,
			"rotationZ": -45,
			"children": [
				{
					"type": "emitter",
					"name": "R00_None",
					"x": -1.5,
					"z": 2.25,
					"props": { "alignMode": "Screen", "emitShape": "Cone", "emitAngle": 0, "emitRate": 5, "maxCount": 20, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.28, "instSpeed": [ 1.5, 0, 0 ] },
					"children": [
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/a.png" }
					]
				},
				{
					"type": "emitter",
					"name": "R01_Base90",
					"x": -1.5,
					"z": 1.8,
					"props": { "alignMode": "Screen", "emitShape": "Cone", "emitAngle": 0, "emitRate": 5, "maxCount": 20, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.28, "instSpeed": [ 1.5, 0, 0 ],
						"instRotation": [ 0, 0, 90 ] },
					"children": [
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/a.png" }
					]
				},
				{
					"type": "emitter",
					"name": "R02_Curve_0_360",
					"x": -1.5,
					"z": 1.35,
					"props": { "alignMode": "Screen", "emitShape": "Cone", "emitAngle": 0, "emitRate": 5, "maxCount": 20, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.28, "instSpeed": [ 1.5, 0, 0 ] },
					"children": [
						{ "type": "curve", "name": "instRotation:z", "keys": [
							{ "time": 0, "value": 0, "mode": 2 },
							{ "time": 1, "value": 360, "mode": 2 }
						] },
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/a.png" }
					]
				},
				{
					"type": "emitter",
					"name": "R03_Base90_Plus_Curve_0_90",
					"x": -1.5,
					"z": 0.9,
					"props": { "alignMode": "Screen", "emitShape": "Cone", "emitAngle": 0, "emitRate": 5, "maxCount": 20, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.28, "instSpeed": [ 1.5, 0, 0 ],
						"instRotation": [ 0, 0, 90 ] },
					"children": [
						{ "type": "curve", "name": "instRotation:z", "keys": [
							{ "time": 0, "value": 0, "mode": 2 },
							{ "time": 1, "value": 90, "mode": 2 }
						] },
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/a.png" }
					]
				},
				{
					"type": "emitter",
					"name": "R04_Rand45",
					"x": -1.5,
					"z": 0.45,
					"props": { "alignMode": "Screen", "emitShape": "Cone", "emitAngle": 0, "emitRate": 5, "maxCount": 20, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.28, "instSpeed": [ 1.5, 0, 0 ],
						"instRotation_rand": [ 0, 0, 45 ] },
					"children": [
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/a.png" }
					]
				},
				{
					"type": "emitter",
					"name": "R05_Base90_Rand45_Curve_0_180",
					"x": -1.5,
					"z": 0,
					"props": { "alignMode": "Screen", "emitShape": "Cone", "emitAngle": 0, "emitRate": 5, "maxCount": 20, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.28, "instSpeed": [ 1.5, 0, 0 ],
						"instRotation": [ 0, 0, 90 ], "instRotation_rand": [ 0, 0, 45 ] },
					"children": [
						{ "type": "curve", "name": "instRotation:z", "keys": [
							{ "time": 0, "value": 0, "mode": 2 },
							{ "time": 1, "value": 180, "mode": 2 }
						] },
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/a.png" }
					]
				},
				{
					"type": "emitter",
					"name": "R06_Rand90_RandCurve_0_1",
					"x": -1.5,
					"z": -0.45,
					"props": { "alignMode": "Screen", "emitShape": "Cone", "emitAngle": 0, "emitRate": 5, "maxCount": 20, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.28, "instSpeed": [ 1.5, 0, 0 ],
						"instRotation_rand": [ 0, 0, 90 ] },
					"children": [
						{ "type": "curve", "name": "instRotation:z:rand", "keys": [
							{ "time": 0, "value": 0, "mode": 2 },
							{ "time": 1, "value": 1, "mode": 2 }
						] },
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/a.png" }
					]
				},
				{
					"type": "emitter",
					"name": "R07_RandomBlend_0_180_IgnoresBaseAndRand",
					"x": -1.5,
					"z": -0.9,
					"props": { "alignMode": "Screen", "emitShape": "Cone", "emitAngle": 0, "emitRate": 5, "maxCount": 20, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.28, "instSpeed": [ 1.5, 0, 0 ],
						"instRotation": [ 0, 0, 90 ], "instRotation_rand": [ 0, 0, 45 ] },
					"children": [
						{ "type": "curve", "name": "instRotation:z", "blendMode": 2, "keys": [
							{ "time": 0, "value": 0, "mode": 2 }
						], "children": [
							{ "type": "curve", "name": "0", "keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 1, "value": 0, "mode": 2 }
							] },
							{ "type": "curve", "name": "1", "keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 1, "value": 180, "mode": 2 }
							] }
						] },
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/a.png" }
					]
				},
				{
					"type": "emitter",
					"name": "R08_StretchX2_Base45",
					"x": -1.5,
					"z": -1.35,
					"props": { "alignMode": "Screen", "emitShape": "Cone", "emitAngle": 0, "emitRate": 5, "maxCount": 20, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.2, "instSpeed": [ 1.5, 0, 0 ],
						"instStretch": [ 2, 1, 1 ], "instRotation": [ 0, 0, 45 ] },
					"children": [
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/a.png" }
					]
				},
				{
					"type": "emitter",
					"name": "R09_AlignNone_Curve_0_360",
					"x": -1.5,
					"z": -1.8,
					"props": { "alignMode": "None", "emitShape": "Cone", "emitAngle": 0, "emitRate": 5, "maxCount": 20, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.28, "instSpeed": [ 1.5, 0, 0 ],
						"instRotation": [ 90, 0, 0 ] },
					"children": [
						{ "type": "curve", "name": "instRotation:y", "keys": [
							{ "time": 0, "value": 0, "mode": 2 },
							{ "time": 1, "value": 360, "mode": 2 }
						] },
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/a.png" }
					]
				},
				{
					"type": "emitter",
					"name": "R10_AlignNone_XYZ_90_0_20",
					"x": -1.5,
					"z": -2.25,
					"props": { "alignMode": "None", "emitShape": "Cone", "emitAngle": 0, "emitRate": 5, "maxCount": 20, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.28, "instSpeed": [ 1.5, 0, 0 ],
						"instRotation": [ 90, 0, 20 ] },
					"children": [
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/a.png" }
					]
				}
			]
		}
	]
}
