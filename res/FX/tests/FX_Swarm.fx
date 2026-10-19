{
	"type": "fx",
	"duration": 3,
	"cullingRadius": 5.3,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{
					"type": "object",
					"name": "MovingWorld",
					"x": 0.86,
					"y": 4.54,
					"children": [
						{
							"type": "curve",
							"name": "position:z",
							"keys": [
								{ "time": 0, "value": -1.5, "mode": 2 },
								{ "time": 0.5, "value": 1.5, "mode": 2 },
								{ "time": 1, "value": -1.5, "mode": 2 }
							],
							"loop": true
						},
						{
							"type": "Swarm",
							"name": "WorldSwarm",
							"numObjects": 10,
							"seed": 3,
							"acceleration": 6,
							"maxSpeed": 4,
							"braking": 4,
							"baseTargetRotationSpeed": 1.5,
							"sphereDistanceScale": 0.6
						}
					]
				},
				{
					"type": "object",
					"name": "MovingRelative",
					"x": 4.54,
					"y": 0.86,
					"children": [
						{
							"type": "curve",
							"name": "position:z",
							"keys": [
								{ "time": 0, "value": -1.5, "mode": 2 },
								{ "time": 0.5, "value": 1.5, "mode": 2 },
								{ "time": 1, "value": -1.5, "mode": 2 }
							],
							"loop": true
						},
						{
							"type": "Swarm",
							"name": "RelativeSwarm",
							"relativeToRoot": true,
							"numObjects": 10,
							"seed": 3,
							"acceleration": 6,
							"maxSpeed": 4,
							"braking": 4,
							"baseTargetRotationSpeed": 1.5,
							"sphereDistanceScale": 0.6
						}
					]
				},
				{
					"type": "Swarm",
					"name": "ScaledParentSwarm",
					"x": -1.4,
					"y": -1.4,
					"z": 1.98,
					"scaleX": 1.3,
					"scaleY": 1.3,
					"scaleZ": 1.3,
					"numObjects": 14,
					"seed": 11,
					"randScale": 0.8,
					"acceleration": 8,
					"accelerationRandom": 0.5,
					"accelerationNoise": 0.5,
					"maxSpeed": 5,
					"maxSpeedRandom": 0.6,
					"maxSpeedNoise": 0.4,
					"braking": 3,
					"baseTargetRotationSpeed": 2,
					"objectSelfSin": 2,
					"objectSelfSinFreq": 6,
					"noiseSpeed": 2,
					"sphereAngleRange": 0.6,
					"sphereDistanceScale": 0.8
				},
				{
					"type": "Swarm",
					"name": "TemplateSwarm",
					"x": -4.228,
					"y": 1.428,
					"z": 1.98,
					"numObjects": 12,
					"seed": 5,
					"acceleration": 7,
					"maxSpeed": 6,
					"braking": 3,
					"baseTargetRotationSpeed": -1.5,
					"autoTrackRotation": true,
					"trackRotationSpeed": 0.8,
					"sphereDistanceScale": 0.7,
					"children": [
						{
							"type": "polygon",
							"name": "quad",
							"kind": 0,
							"args": [ 0 ],
							"scaleX": 0.6,
							"scaleY": 0.6,
							"scaleZ": 0.6,
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less", "emissive": 1.5 } },
									"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
								}
							]
						}
					]
				},
				{
					"type": "Swarm",
					"name": "SingleObject",
					"x": 1.428,
					"y": -4.228,
					"z": 1.98,
					"numObjects": 1,
					"seed": 2,
					"acceleration": 10,
					"maxSpeed": 8,
					"braking": 2,
					"baseTargetRotationSpeed": 4,
					"sphereAngleRange": 0,
					"sphereDistanceScale": 1
				}
			]
		}
	]
}
