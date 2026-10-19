{
	"type": "fx",
	"duration": 2,
	"cullingRadius": 3.1,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"z": -0.6,
			"rotationZ": -45,
			"children": [
				{
					"type": "emitter",
					"name": "P0_NoPivot_RotationCurve",
					"x": -1.5,
					"z": 2.1,
					"props": { "alignMode": "Screen", "emitShape": "Cone", "emitAngle": 0, "emitRate": 4, "maxCount": 16, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.24, "instSpeed": [ 1.5, 0, 0 ] },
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
					"name": "P1_Pivot_RotationCurve",
					"x": -1.5,
					"z": 1.5,
					"props": { "alignMode": "Screen", "emitShape": "Cone", "emitAngle": 0, "emitRate": 4, "maxCount": 16, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.24, "instSpeed": [ 1.5, 0, 0 ],
						"instPivot": [ 0.3, 0, 0 ] },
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
					"name": "P2_Offset_RotationCurve",
					"x": -1.5,
					"z": 0.9,
					"props": { "alignMode": "Screen", "emitShape": "Cone", "emitAngle": 0, "emitRate": 4, "maxCount": 16, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.24, "instSpeed": [ 1.5, 0, 0 ],
						"instOffset": [ 0.3, 0, 0 ] },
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
					"name": "P3_Pivot_And_Offset",
					"x": -1.5,
					"z": 0.3,
					"props": { "alignMode": "Screen", "emitShape": "Cone", "emitAngle": 0, "emitRate": 4, "maxCount": 16, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.24, "instSpeed": [ 1.5, 0, 0 ],
						"instPivot": [ 0.3, 0, 0 ], "instOffset": [ 0, 0, 0.3 ] },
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
					"name": "P4_Pivot_Base90",
					"x": -1.5,
					"z": -0.3,
					"props": { "alignMode": "Screen", "emitShape": "Cone", "emitAngle": 0, "emitRate": 4, "maxCount": 16, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.24, "instSpeed": [ 1.5, 0, 0 ],
						"instPivot": [ 0.3, 0, 0 ], "instRotation": [ 0, 0, 90 ] },
					"children": [
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/a.png" }
					]
				},
				{
					"type": "emitter",
					"name": "P5_Pivot_AdditiveCurve",
					"x": -1.5,
					"z": -0.9,
					"props": { "alignMode": "Screen", "emitShape": "Cone", "emitAngle": 0, "emitRate": 4, "maxCount": 16, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.24, "instSpeed": [ 1.5, 0, 0 ],
						"instPivot": [ 0.3, 0, 0 ] },
					"children": [
						{ "type": "curve", "name": "instPivot:x", "keys": [
							{ "time": 0, "value": 0, "mode": 2 },
							{ "time": 1, "value": 0.3, "mode": 2 }
						] },
						{ "type": "curve", "name": "instRotation:z", "keys": [
							{ "time": 0, "value": 0, "mode": 2 },
							{ "time": 1, "value": 180, "mode": 2 }
						] },
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/a.png" }
					]
				},
				{
					"type": "emitter",
					"name": "P6_Pivot_Rand",
					"x": -1.5,
					"z": -1.5,
					"props": { "alignMode": "Screen", "emitShape": "Cone", "emitAngle": 0, "emitRate": 4, "maxCount": 16, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.24, "instSpeed": [ 1.5, 0, 0 ],
						"instPivot": [ 0.3, 0, 0 ], "instPivot_rand": [ 0.2, 0.2, 0 ] },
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
					"name": "P7_Pivot_Stretch",
					"x": -1.5,
					"z": -2.1,
					"props": { "alignMode": "Screen", "emitShape": "Cone", "emitAngle": 0, "emitRate": 4, "maxCount": 16, "lifeTime": 2, "warmUpTime": 2, "instScale": 0.24, "instSpeed": [ 1.5, 0, 0 ],
						"instPivot": [ 0.3, 0, 0 ], "instStretch": [ 2, 0.5, 1 ] },
					"children": [
						{ "type": "curve", "name": "instRotation:z", "keys": [
							{ "time": 0, "value": 0, "mode": 2 },
							{ "time": 1, "value": 360, "mode": 2 }
						] },
						{ "type": "material", "name": "material", "props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255 } }, "diffuseMap": "Textures/Alphas/a.png" }
					]
				}
			]
		}
	]
}
