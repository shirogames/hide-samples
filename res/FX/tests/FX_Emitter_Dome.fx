{
	"type": "fx",
	"duration": 1.5,
	"cullingRadius": 4.5,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{
					"type": "emitter",
					"name": "Volume",
					"props": {
						"alignMode": "Screen",
						"emitType": "Burst",
						"burstParticleCount": 150,
						"maxCount": 150,
						"lifeTime": 2,
						"instScale": 0.15,
						"emitShape": "Dome",
						"simulationSpace": "World"
					},
					"x": -3.011,
					"y": 0.807,
					"z": 2.205,
					"scaleX": 2,
					"scaleY": 2,
					"scaleZ": 2,
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": {
								"PBR": {
									"mode": "BeforeTonemapping",
									"blend": "Alpha",
									"shadows": false,
									"culling": "None",
									"colorMask": 255,
									"depthTest": "Less"
								}
							},
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						}
					]
				},
				{
					"type": "emitter",
					"name": "Surface",
					"props": {
						"alignMode": "Screen",
						"emitType": "Burst",
						"burstParticleCount": 150,
						"maxCount": 150,
						"lifeTime": 2,
						"instScale": 0.15,
						"emitShape": "Dome",
						"simulationSpace": "World",
						"emitSurface": true
					},
					"x": -1.102,
					"y": -1.102,
					"z": 2.205,
					"scaleX": 2,
					"scaleY": 2,
					"scaleZ": 2,
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": {
								"PBR": {
									"mode": "BeforeTonemapping",
									"blend": "Alpha",
									"shadows": false,
									"culling": "None",
									"colorMask": 255,
									"depthTest": "Less"
								}
							},
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						}
					]
				},
				{
					"type": "emitter",
					"name": "Surface_Cut025",
					"props": {
						"alignMode": "Screen",
						"emitType": "Burst",
						"burstParticleCount": 150,
						"maxCount": 150,
						"lifeTime": 2,
						"instScale": 0.15,
						"emitShape": "Dome",
						"simulationSpace": "World",
						"emitSurface": true,
						"emitDomeCut": 0.25
					},
					"x": 0.807,
					"y": -3.011,
					"z": 2.205,
					"scaleX": 2,
					"scaleY": 2,
					"scaleZ": 2,
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": {
								"PBR": {
									"mode": "BeforeTonemapping",
									"blend": "Alpha",
									"shadows": false,
									"culling": "None",
									"colorMask": 255,
									"depthTest": "Less"
								}
							},
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						}
					]
				},
				{
					"type": "emitter",
					"name": "Volume_Cut085",
					"props": {
						"alignMode": "Screen",
						"emitType": "Burst",
						"burstParticleCount": 150,
						"maxCount": 150,
						"lifeTime": 2,
						"instScale": 0.15,
						"emitShape": "Dome",
						"simulationSpace": "World",
						"emitDomeCut": 0.85
					},
					"x": -1.909,
					"y": 1.909,
					"z": 0.0,
					"scaleX": 2,
					"scaleY": 2,
					"scaleZ": 2,
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": {
								"PBR": {
									"mode": "BeforeTonemapping",
									"blend": "Alpha",
									"shadows": false,
									"culling": "None",
									"colorMask": 255,
									"depthTest": "Less"
								}
							},
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						}
					]
				},
				{
					"type": "emitter",
					"name": "Surface_Flip",
					"props": {
						"alignMode": "Screen",
						"emitType": "Burst",
						"burstParticleCount": 150,
						"maxCount": 150,
						"lifeTime": 2,
						"instScale": 0.15,
						"emitShape": "Dome",
						"simulationSpace": "World",
						"emitSurface": true,
						"emitDomeFlip": true
					},
					"x": -0.0,
					"y": 0.0,
					"z": 0.0,
					"scaleX": 2,
					"scaleY": 2,
					"scaleZ": 2,
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": {
								"PBR": {
									"mode": "BeforeTonemapping",
									"blend": "Alpha",
									"shadows": false,
									"culling": "None",
									"colorMask": 255,
									"depthTest": "Less"
								}
							},
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						}
					]
				},
				{
					"type": "emitter",
					"name": "Volume_Flip_Cut03",
					"props": {
						"alignMode": "Screen",
						"emitType": "Burst",
						"burstParticleCount": 150,
						"maxCount": 150,
						"lifeTime": 2,
						"instScale": 0.15,
						"emitShape": "Dome",
						"simulationSpace": "World",
						"emitDomeFlip": true,
						"emitDomeCut": 0.3
					},
					"x": 1.909,
					"y": -1.909,
					"z": 0.0,
					"scaleX": 2,
					"scaleY": 2,
					"scaleZ": 2,
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": {
								"PBR": {
									"mode": "BeforeTonemapping",
									"blend": "Alpha",
									"shadows": false,
									"culling": "None",
									"colorMask": 255,
									"depthTest": "Less"
								}
							},
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						}
					]
				},
				{
					"type": "emitter",
					"name": "Surface_Normal_Speed",
					"props": {
						"alignMode": "Screen",
						"emitType": "Burst",
						"burstParticleCount": 150,
						"maxCount": 150,
						"lifeTime": 2,
						"instScale": 0.15,
						"emitShape": "Dome",
						"simulationSpace": "World",
						"emitSurface": true,
						"emitOrientation": "Normal",
						"instStartSpeed": [
							0.25,
							0,
							0
						]
					},
					"x": -0.807,
					"y": 3.011,
					"z": -2.205,
					"scaleX": 2,
					"scaleY": 2,
					"scaleZ": 2,
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": {
								"PBR": {
									"mode": "BeforeTonemapping",
									"blend": "Alpha",
									"shadows": false,
									"culling": "None",
									"colorMask": 255,
									"depthTest": "Less"
								}
							},
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						}
					]
				},
				{
					"type": "emitter",
					"name": "Volume_Cut1",
					"props": {
						"alignMode": "Screen",
						"emitType": "Burst",
						"burstParticleCount": 150,
						"maxCount": 150,
						"lifeTime": 2,
						"instScale": 0.15,
						"emitShape": "Dome",
						"simulationSpace": "World",
						"emitDomeCut": 1
					},
					"x": 1.102,
					"y": 1.102,
					"z": -2.205,
					"scaleX": 2,
					"scaleY": 2,
					"scaleZ": 2,
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": {
								"PBR": {
									"mode": "BeforeTonemapping",
									"blend": "Alpha",
									"shadows": false,
									"culling": "None",
									"colorMask": 255,
									"depthTest": "Less"
								}
							},
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						}
					]
				},
				{
					"type": "emitter",
					"name": "Surface_Cut0",
					"props": {
						"alignMode": "Screen",
						"emitType": "Burst",
						"burstParticleCount": 150,
						"maxCount": 150,
						"lifeTime": 2,
						"instScale": 0.15,
						"emitShape": "Dome",
						"simulationSpace": "World",
						"emitSurface": true,
						"emitDomeCut": 0
					},
					"x": 3.011,
					"y": -0.807,
					"z": -2.205,
					"scaleX": 2,
					"scaleY": 2,
					"scaleZ": 2,
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": {
								"PBR": {
									"mode": "BeforeTonemapping",
									"blend": "Alpha",
									"shadows": false,
									"culling": "None",
									"colorMask": 255,
									"depthTest": "Less"
								}
							},
							"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
						}
					]
				}
			]
		}
	]
}