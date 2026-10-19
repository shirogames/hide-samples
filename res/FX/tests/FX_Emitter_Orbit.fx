{
	"type": "fx",
	"duration": 2,
	"cullingRadius": 2.5,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{
					"type": "object",
					"name": "Tilt_World",
					"x": -1.2,
					"y": 1.2,
					"rotationX": 35,
					"children": [
						{
							"type": "emitter",
							"name": "Orbit_World",
							"scaleZ": 0.02,
							"props": {
								"simulationSpace": "World",
								"lifeTime": 2.1,
								"alignMode": "Screen",
								"emitType": "Burst",
								"burstCount": 1,
								"burstDelay": 1,
								"burstParticleCount": 8,
								"maxCount": 8,
								"emitShape": "Cylinder",
								"emitSurface": true,
								"emitRad1": 1,
								"emitRad2": 1,
							"emitAngle": 360,
								"randomGradient": {
									"stops": [
										{
											"position": 0,
											"color": -16711681
										},
										{
											"position": 1,
											"color": -256
										}
									],
									"resolution": 64,
									"isVertical": false,
									"interpolation": "Linear",
									"colorMode": 0
								},
								"instOrbitSpeed": [
									0,
									0,
									3
								],
								"instScale": 0.15
							},
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": {
										"PBR": {
											"colorMask": 255,
											"culling": "None",
											"shadows": false,
											"blend": "Alpha",
											"mode": "BeforeTonemapping"
										}
									},
									"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
								}
							]
						}
					]
				},
				{
					"type": "object",
					"name": "Tilt_Local",
					"x": 1.2,
					"y": 1.2,
					"rotationX": 35,
					"children": [
						{
							"type": "emitter",
							"name": "Orbit_Local",
							"scaleZ": 0.02,
							"props": {
								"simulationSpace": "Local",
								"lifeTime": 2.1,
								"alignMode": "Screen",
								"emitType": "Burst",
								"burstCount": 1,
								"burstDelay": 1,
								"burstParticleCount": 8,
								"maxCount": 8,
								"emitShape": "Cylinder",
								"emitSurface": true,
								"emitRad1": 1,
								"emitRad2": 1,
							"emitAngle": 360,
								"randomGradient": {
									"stops": [
										{
											"position": 0,
											"color": -16711681
										},
										{
											"position": 1,
											"color": -256
										}
									],
									"resolution": 64,
									"isVertical": false,
									"interpolation": "Linear",
									"colorMode": 0
								},
								"instOrbitSpeed": [
									0,
									0,
									3
								],
								"instScale": 0.15
							},
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": {
										"PBR": {
											"colorMask": 255,
											"culling": "None",
											"shadows": false,
											"blend": "Alpha",
											"mode": "BeforeTonemapping"
										}
									},
									"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
								}
							]
						}
					]
				},
				{
					"type": "object",
					"name": "Tilt_Local_Offset",
					"x": -1.2,
					"y": -1.2,
					"rotationX": 35,
					"children": [
						{
							"type": "emitter",
							"name": "Orbit_Local_Offset",
							"scaleZ": 0.02,
							"x": 0.3,
							"y": 0.2,
							"rotationY": 30,
							"props": {
								"simulationSpace": "Local",
								"lifeTime": 2.1,
								"alignMode": "Screen",
								"emitType": "Burst",
								"burstCount": 1,
								"burstDelay": 1,
								"burstParticleCount": 8,
								"maxCount": 8,
								"emitShape": "Cylinder",
								"emitSurface": true,
								"emitRad1": 1,
								"emitRad2": 1,
							"emitAngle": 360,
								"randomGradient": {
									"stops": [
										{
											"position": 0,
											"color": -16711681
										},
										{
											"position": 1,
											"color": -256
										}
									],
									"resolution": 64,
									"isVertical": false,
									"interpolation": "Linear",
									"colorMode": 0
								},
								"instOrbitSpeed": [
									0,
									0,
									3
								],
								"instScale": 0.15
							},
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": {
										"PBR": {
											"colorMask": 255,
											"culling": "None",
											"shadows": false,
											"blend": "Alpha",
											"mode": "BeforeTonemapping"
										}
									},
									"diffuseMap": "Textures/Alphas/Gradient_Radial.png"
								}
							]
						}
					]
				},
				{
					"type": "object",
					"name": "Tilt_Local_Scaled",
					"x": 1.2,
					"y": -1.2,
					"rotationX": 35,
					"scaleX": 0.7,
					"scaleY": 0.7,
					"scaleZ": 0.7,
					"children": [
						{
							"type": "emitter",
							"name": "Orbit_Local_Scaled",
							"scaleZ": 0.02,
							"props": {
								"simulationSpace": "Local",
								"lifeTime": 2.1,
								"alignMode": "Screen",
								"emitType": "Burst",
								"burstCount": 1,
								"burstDelay": 1,
								"burstParticleCount": 8,
								"maxCount": 8,
								"emitShape": "Cylinder",
								"emitSurface": true,
								"emitRad1": 1,
								"emitRad2": 1,
							"emitAngle": 360,
								"randomGradient": {
									"stops": [
										{
											"position": 0,
											"color": -16711681
										},
										{
											"position": 1,
											"color": -256
										}
									],
									"resolution": 64,
									"isVertical": false,
									"interpolation": "Linear",
									"colorMode": 0
								},
								"instOrbitSpeed": [
									0,
									0,
									3
								],
								"instScale": 0.15,
								"particleScaling": "None"
							},
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": {
										"PBR": {
											"colorMask": 255,
											"culling": "None",
											"shadows": false,
											"blend": "Alpha",
											"mode": "BeforeTonemapping"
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
	]
}