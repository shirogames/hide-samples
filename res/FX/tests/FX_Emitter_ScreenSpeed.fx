{
	"type": "fx",
	"duration": 2,
	"cullingRadius": 2.9,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{
					"type": "emitter",
					"name": "Speed_World",
					"props": {
						"alignMode": "Speed",
						"emitRate": 12,
						"maxCount": 30,
						"lifeTime": 1,
						"instScale": 0.75,
						"instStretch": [ 1.6, 0.5, 1 ],
						"emitShape": "Cone",
						"emitAngle": 90,
						"emitOrientation": "Normal",
						"instStartSpeed": [ 1.2, 0, 0 ],
						"instWorldAcceleration": [ 0, 0, -2 ],
						"simulationSpace": "World"
					},
					"x": -2.72,
					"y": -2.72,
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
							"diffuseMap": "Textures/Alphas/Gradient_Cyl.jpg"
						}
					]
				},
				{
					"type": "emitter",
					"name": "ScreenSpeed_World",
					"props": {
						"alignMode": "ScreenSpeed",
						"emitRate": 12,
						"maxCount": 30,
						"lifeTime": 1,
						"instScale": 0.75,
						"instStretch": [ 1.6, 0.5, 1 ],
						"emitShape": "Cone",
						"emitAngle": 90,
						"emitOrientation": "Normal",
						"instStartSpeed": [ 1.2, 0, 0 ],
						"instWorldAcceleration": [ 0, 0, -2 ],
						"simulationSpace": "World"
					},
					"x": -0.26,
					"y": -0.26,
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
							"diffuseMap": "Textures/Alphas/Gradient_Cyl.jpg"
						}
					]
				},
				{
					"type": "object",
					"name": "Tilted",
					"x": 2.16,
					"y": 0.54,
					"rotationX": 60,
					"rotationZ": 45,
					"children": [
						{
							"type": "emitter",
							"name": "ScreenSpeed_Local",
							"props": {
								"alignMode": "ScreenSpeed",
								"emitRate": 12,
								"maxCount": 30,
								"lifeTime": 1,
								"instScale": 0.75,
								"instStretch": [ 1.6, 0.5, 1 ],
								"emitShape": "Cone",
								"emitAngle": 60,
								"emitOrientation": "Normal",
								"instStartSpeed": [ 1.2, 0, 0 ],
								"instAcceleration": [ 0, 0, -2 ],
								"simulationSpace": "Local"
							},
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Alpha", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
									"diffuseMap": "Textures/Alphas/Gradient_Cyl.jpg"
								}
							]
						}
					]
				},
				{
					"type": "emitter",
					"name": "ScreenSpeed_Streaks",
					"props": {
						"alignMode": "ScreenSpeed",
						"emitRate": 30,
						"maxCount": 60,
						"lifeTime": 0.6,
						"instScale": 0.5,
						"instStretch": [ 2.5, 0.25, 1 ],
						"emitShape": "Sphere",
						"emitRad1": 0.2,
						"emitOrientation": "Normal",
						"instStartSpeed": [ 3, 0, 0 ],
						"instDampen": 2,
						"simulationSpace": "World"
					},
					"x": 0.54,
					"y": 2.16,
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
		}
	]
}
