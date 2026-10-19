{
	"type": "fx",
	"duration": 1,
	"cullingRadius": 0.95,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"x": -0.36,
			"y": 0.11,
			"z": 0.18,
			"children": [
				{
					"type": "emitter",
					"name": "Burst",
					"props": {
						"alignMode": "Screen",
						"emitType": "Burst",
						"burstParticleCount": 12,
						"burstCount": 3,
						"burstDelay": 0.35,
						"maxCount": 60,
						"lifeTime": 0.6,
						"instScale": 0.45,
						"emitShape": "Cone",
						"emitAngle": 120,
						"emitOrientation": "Normal",
						"instStartSpeed": [ 2.2, 0, 0 ],
						"instWorldAcceleration": [ 0, 0, -1.5 ],
						"simulationSpace": "World"
					},
					"children": [
						{
							"type": "curve",
							"name": "instScale",
							"keys": [
								{ "time": 0, "value": 1, "mode": 2 },
								{ "time": 1, "value": 0, "mode": 2 }
							]
						},
						{
							"type": "material",
							"name": "material",
							"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less", "emissive": 2 } },
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						}
					]
				},
				{
					"type": "event",
					"name": "loop",
					"time": 0.4
				},
				{
					"type": "event",
					"name": "end",
					"time": 0.8
				}
			]
		}
	]
}
