{
	"type": "fx",
	"duration": 2,
	"cullingRadius": 2.3,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{
					"type": "emitter",
					"name": "Scale_Rand_Curve",
					"props": {
						"alignMode": "Screen",
						"emitRate": 20,
						"maxCount": 60,
						"lifeTime": 1.2,
						"instScale": 0.4,
						"instScale_rand": 0.25,
						"emitShape": "Sphere",
						"emitRad1": 0.3
					},
					"x": -1.06,
					"y": -3.7,
					"children": [
						{
							"type": "curve",
							"name": "instScale",
							"keyMode": 0,
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 0.3, "value": 1.6, "prevHandle": { "dv": -0.8, "dt": -0.15 }, "nextHandle": { "dv": 0.2, "dt": 0.2 } },
								{ "time": 1, "value": 0, "mode": 2 }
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
					"type": "emitter",
					"name": "ScaleOverTime",
					"props": {
						"alignMode": "Screen",
						"emitRate": 20,
						"maxCount": 60,
						"lifeTime": 1.2,
						"instScale": 0.4,
						"instScaleOverTime": 1,
						"emitShape": "Sphere",
						"emitRad1": 0.28
					},
					"x": -1.94,
					"y": -2.82,
					"children": [
						{
							"type": "curve",
							"name": "instScaleOverTime",
							"keys": [
								{ "time": 0, "value": 0.2, "mode": 2 },
								{ "time": 1, "value": 2, "mode": 2 }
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
					"type": "emitter",
					"name": "Stretch_Rand_Curves",
					"props": {
						"alignMode": "Screen",
						"emitRate": 20,
						"maxCount": 60,
						"lifeTime": 1.2,
						"instScale": 0.4,
						"instStretch": [ 1.5, 0.6, 1 ],
						"instStretch_rand": [ 0.3, 0.2, 0 ],
						"emitShape": "Sphere",
						"emitRad1": 0.3
					},
					"x": -2.82,
					"y": -1.94,
					"children": [
						{
							"type": "curve",
							"name": "instStretch:x",
							"keys": [
								{ "time": 0, "value": 1, "mode": 2 },
								{ "time": 1, "value": 2.5, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "instStretch:y",
							"keys": [
								{ "time": 0, "value": 1, "mode": 2 },
								{ "time": 1, "value": 0.2, "mode": 2 }
							]
						},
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
					"name": "StretchVelocity",
					"props": {
						"alignMode": "Speed",
						"emitRate": 20,
						"maxCount": 60,
						"lifeTime": 0.5,
						"instScale": 0.3,
						"instStretchVelocity": 0.8,
						"instStretchVelocity_rand": 0.4,
						"emitShape": "Cone",
						"emitAngle": 70,
						"emitOrientation": "Normal",
						"instStartSpeed": [ 3, 0, 0 ],
						"instWorldAcceleration": [ 0, 0, -4 ],
						"simulationSpace": "World"
					},
					"x": -3.7,
					"y": -1.06,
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
					"name": "Rotation_AdditiveCurve",
					"props": {
						"alignMode": "Screen",
						"emitRate": 15,
						"maxCount": 40,
						"lifeTime": 1.5,
						"instScale": 0.4,
						"instRotation": [ 0, 0, 45 ],
						"instRotation_rand": [ 0, 0, 90 ],
						"emitShape": "Sphere",
						"emitRad1": 0.4
					},
					"x": 1.16,
					"y": -1.48,
					"children": [
						{
							"type": "curve",
							"name": "instRotation:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 1, "value": 360, "mode": 2 }
							]
						},
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleY": 0.4,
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
					"name": "Offset_AdditiveCurve",
					"props": {
						"alignMode": "Screen",
						"emitRate": 20,
						"maxCount": 60,
						"lifeTime": 1.5,
						"instScale": 0.3,
						"instOffset": [ 0, 0, 0.3 ],
						"instOffset_rand": [ 0.2, 0.2, 0 ],
						"emitShape": "Sphere",
						"emitRad1": 0.25
					},
					"x": 0.28,
					"y": -0.6,
					"children": [
						{
							"type": "curve",
							"name": "instOffset:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 1, "value": 1.5, "mode": 2 }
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
					"type": "emitter",
					"name": "ParticleScaling_None",
					"props": {
						"alignMode": "Screen",
						"emitRate": 20,
						"maxCount": 60,
						"lifeTime": 1.2,
						"instScale": 0.4,
						"particleScaling": "None",
						"emitShape": "Sphere",
						"emitRad1": 0.3,
						"simulationSpace": "World"
					},
					"x": -0.6,
					"y": 0.28,
					"scaleX": 2,
					"scaleY": 2,
					"scaleZ": 2,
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
					"name": "FollowRotation",
					"props": {
						"alignMode": "None",
						"emitRate": 15,
						"maxCount": 40,
						"lifeTime": 1.5,
						"instScale": 0.4,
						"followRotation": true,
						"emitShape": "Sphere",
						"emitRad1": 0.3,
						"simulationSpace": "World"
					},
					"x": -1.48,
					"y": 1.16,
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
							"scaleY": 0.4,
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
					"name": "AnimatedEmitterTransform",
					"props": {
						"alignMode": "Screen",
						"emitRate": 20,
						"maxCount": 60,
						"lifeTime": 1,
						"instScale": 0.3,
						"emitShape": "Sphere",
						"emitRad1": 0.25,
						"simulationSpace": "World"
					},
					"x": 1.61,
					"y": 0.73,
					"children": [
						{
							"type": "curve",
							"name": "scale",
							"keys": [
								{ "time": 0, "value": 0.3, "mode": 2 },
								{ "time": 1, "value": 2, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "position:z",
							"keys": [
								{ "time": 0, "value": -0.6, "mode": 2 },
								{ "time": 1, "value": 0.6, "mode": 2 }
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
					"type": "emitter",
					"name": "VisibilityCurve",
					"props": {
						"alignMode": "Screen",
						"emitRate": 30,
						"maxCount": 60,
						"lifeTime": 1,
						"instScale": 0.3,
						"emitShape": "Sphere",
						"emitRad1": 0.3
					},
					"x": 0.73,
					"y": 1.61,
					"children": [
						{
							"type": "curve",
							"name": "visibility",
							"keyMode": 3,
							"keys": [
								{ "time": 0, "value": 1, "mode": 3 },
								{ "time": 0.5, "value": 0, "mode": 3 },
								{ "time": 0.75, "value": 1, "mode": 3 }
							]
						},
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
