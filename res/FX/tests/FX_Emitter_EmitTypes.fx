{
	"type": "fx",
	"duration": 2.2,
	"cullingRadius": 4.2,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"x": 0.617,
			"y": 0.01,
			"z": -0.443,
			"children": [
				{
					"type": "emitter",
					"name": "Infinity_RateCurve",
					"props": {
						"alignMode": "Screen",
						"emitRate": 30,
						"maxCount": 200,
						"lifeTime": 0.8,
						"instScale": 0.35,
						"emitShape": "Sphere",
						"emitRad1": 0.5,
						"simulationSpace": "World",
						"instStartWorldSpeed": [ 0, 0, 2.5 ]
					},
					"x": 1.344,
					"y": -1.344,
					"z": 1.1,
					"children": [
						{
							"type": "curve",
							"name": "emitRate",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 0.2, "value": 1, "mode": 2 },
								{ "time": 0.5, "value": 1, "mode": 2 },
								{ "time": 0.6, "value": 0, "mode": 2 },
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
					"name": "InfinityRandom",
					"props": {
						"alignMode": "Screen",
						"emitType": "InfinityRandom",
						"emitRateMin": 2,
						"emitRateMax": 40,
						"emitRateChangeDelay": 0.4,
						"maxCount": 200,
						"lifeTime": 0.8,
						"instScale": 0.35,
						"emitShape": "Sphere",
						"emitRad1": 0.5,
						"simulationSpace": "World",
						"instStartWorldSpeed": [ 0, 0, 2.5 ]
					},
					"x": 0,
					"y": 0,
					"z": 1.1,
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
					"name": "Burst_Delayed",
					"props": {
						"alignMode": "Screen",
						"emitType": "Burst",
						"burstCount": 4,
						"burstDelay": 0.35,
						"burstParticleCount": 8,
						"delay": 0.5,
						"maxCount": 200,
						"lifeTime": 0.8,
						"instScale": 0.35,
						"emitShape": "Sphere",
						"emitRad1": 0.5,
						"simulationSpace": "World",
						"instStartWorldSpeed": [ 0, 0, 2.5 ]
					},
					"x": -1.344,
					"y": 1.344,
					"z": 1.1,
					"children": [
						{
							"type": "curve",
							"name": "burstParticleCount",
							"keys": [
								{ "time": 0, "value": 0.2, "mode": 2 },
								{ "time": 1, "value": 1, "mode": 2 }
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
					"name": "BurstDuration_WarmUp",
					"props": {
						"alignMode": "Screen",
						"emitType": "BurstDuration",
						"emitDuration": 1.2,
						"emitRate": 25,
						"warmUpTime": 0.6,
						"speedFactor": 0.5,
						"seedGroup": 7,
						"maxCount": 12,
						"lifeTime": 1,
						"lifeTimeRand": 0.4,
						"instScale": 0.35,
						"emitShape": "Sphere",
						"emitRad1": 0.5,
						"simulationSpace": "World",
						"instStartWorldSpeed": [ 0, 0, 2.5 ]
					},
					"x": 1.344,
					"y": -1.344,
					"z": -2.9,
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
					"name": "NegativeWarmUp_IsADelay",
					"props": {
						"alignMode": "Screen",
						"emitRate": 25,
						"warmUpTime": -0.8,
						"maxCount": 40,
						"lifeTime": 1,
						"instScale": 0.35,
						"emitShape": "Sphere",
						"emitRad1": 0.5,
						"simulationSpace": "World",
						"instStartWorldSpeed": [ 0, 0, 2.5 ]
					},
					"x": 0,
					"y": 0,
					"z": -2.9,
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
					"name": "Delay_Reference",
					"props": {
						"alignMode": "Screen",
						"emitRate": 25,
						"delay": 0.8,
						"maxCount": 40,
						"lifeTime": 1,
						"instScale": 0.35,
						"emitShape": "Sphere",
						"emitRad1": 0.5,
						"simulationSpace": "World",
						"instStartWorldSpeed": [ 0, 0, 2.5 ]
					},
					"x": -1.344,
					"y": 1.344,
					"z": -2.9,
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
					"name": "Duration_RateCurveClamped",
					"props": {
						"alignMode": "Screen",
						"emitType": "Duration",
						"emitRate": 40,
						"emitDuration": 0.6,
						"maxCount": 120,
						"lifeTime": 1,
						"instScale": 0.35,
						"emitShape": "Sphere",
						"emitRad1": 0.5,
						"simulationSpace": "World",
						"instStartWorldSpeed": [ 0, 0, 2.5 ]
					},
					"x": 2.688,
					"y": -2.688,
					"z": 1.1,
					"children": [
						{
							"type": "curve",
							"name": "emitRate",
							"keys": [
								{ "time": 0, "value": 1, "mode": 2 },
								{ "time": 0.6, "value": 0.4, "mode": 2 },
								{ "time": 1.2, "value": 0, "mode": 2 }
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
