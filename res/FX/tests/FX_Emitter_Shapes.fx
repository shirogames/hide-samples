{
	"type": "fx",
	"duration": 1.5,
	"cullingRadius": 4.9,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{
					"type": "emitter",
					"name": "Sphere_Volume",
					"props": {
						"alignMode": "Screen",
						"emitType": "Burst",
						"burstParticleCount": 60,
						"maxCount": 60,
						"lifeTime": 2,
						"instScale": 0.35,
						"emitShape": "Sphere",
						"emitRad1": 1,
						"simulationSpace": "World"
					},
					"x": 3.152,
					"y": -2.152,
					"z": 3.7,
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
					"name": "Sphere_Surface",
					"props": {
						"alignMode": "Screen",
						"emitType": "Burst",
						"burstParticleCount": 60,
						"maxCount": 60,
						"lifeTime": 2,
						"instScale": 0.35,
						"emitShape": "Sphere",
						"emitRad1": 1,
						"emitSurface": true,
						"simulationSpace": "World"
					},
					"x": 1.384,
					"y": -0.384,
					"z": 3.7,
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
					"name": "Box",
					"props": {
						"alignMode": "Screen",
						"emitType": "Burst",
						"burstParticleCount": 60,
						"maxCount": 60,
						"lifeTime": 2,
						"instScale": 0.35,
						"emitShape": "Box",
						"simulationSpace": "World"
					},
					"x": -0.384,
					"y": 1.384,
					"z": 3.7,
					"scaleX": 2,
					"scaleY": 0.6,
					"scaleZ": 1.4,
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
					"name": "Cone_NarrowAngle",
					"props": {
						"alignMode": "Screen",
						"emitType": "Burst",
						"burstParticleCount": 60,
						"maxCount": 60,
						"lifeTime": 2,
						"instScale": 0.45,
						"emitShape": "Cone",
						"emitAngle": 25,
						"emitOrientation": "Normal",
						"instStartSpeed": [ 1.2, 0, 0 ],
						"simulationSpace": "World"
					},
					"x": -2.47,
					"y": 3.47,
					"z": -7.5,
					"rotationY": -90,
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
					"name": "Cone_AngleCurve",
					"props": {
						"alignMode": "Screen",
						"emitRate": 55,
						"maxCount": 120,
						"lifeTime": 0.7,
						"instScale": 0.35,
						"emitShape": "Cone",
						"emitAngle": 360,
						"emitOrientation": "Normal",
						"instStartSpeed": [ 1.5, 0, 0 ],
						"simulationSpace": "World"
					},
					"x": -0.384,
					"y": 1.384,
					"z": -0.6,
					"rotationY": -90,
					"children": [
						{
							"type": "curve",
							"name": "emitAngle",
							"keys": [
								{ "time": 0, "value": 0.05, "mode": 2 },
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
					"name": "Orientation_Random",
					"props": {
						"alignMode": "Screen",
						"emitRate": 35,
						"maxCount": 60,
						"lifeTime": 0.8,
						"instScale": 0.4,
						"instStretch": [ 2, 0.5, 1 ],
						"emitShape": "Cone",
						"emitAngle": 90,
						"emitOrientation": "Random",
						"instStartSpeed": [ 1.5, 0, 0 ],
						"simulationSpace": "World"
					},
					"x": 2.62,
					"y": -2.47,
					"z": -6.6,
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
					"name": "Cylinder_Full",
					"props": {
						"alignMode": "Screen",
						"emitType": "Burst",
						"burstParticleCount": 60,
						"maxCount": 60,
						"lifeTime": 2,
						"instScale": 0.35,
						"emitShape": "Cylinder",
						"emitRad1": 1,
						"emitRad2": 1,
						"simulationSpace": "World"
					},
					"x": 3.152,
					"y": -2.152,
					"z": -0.6,
					"scaleX": 2.4,
					"scaleY": 2.4,
					"scaleZ": 2.4,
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
					"name": "Cylinder_Ring_Surface",
					"props": {
						"alignMode": "Screen",
						"emitType": "Burst",
						"burstParticleCount": 60,
						"maxCount": 60,
						"lifeTime": 2,
						"instScale": 0.35,
						"emitShape": "Cylinder",
						"emitRad1": 1,
						"emitRad2": 0.15,
						"emitSurface": true,
						"simulationSpace": "World"
					},
					"x": 1.384,
					"y": -0.384,
					"z": -0.6,
					"scaleX": 2.4,
					"scaleY": 2.4,
					"scaleZ": 2.4,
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
					"name": "Orientation_Forward",
					"props": {
						"alignMode": "Screen",
						"emitRate": 35,
						"maxCount": 60,
						"lifeTime": 0.8,
						"instScale": 0.4,
						"instStretch": [ 2, 0.5, 1 ],
						"emitShape": "Cone",
						"emitAngle": 90,
						"emitOrientation": "Forward",
						"instStartSpeed": [ 1.5, 0, 0 ],
						"simulationSpace": "World"
					},
					"x": -2.404,
					"y": 2.904,
					"z": 3.7,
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
					"name": "Orientation_Speed",
					"props": {
						"alignMode": "Screen",
						"emitRate": 35,
						"maxCount": 60,
						"lifeTime": 0.8,
						"instScale": 0.4,
						"instStretch": [ 2, 0.5, 1 ],
						"emitShape": "Cone",
						"emitAngle": 90,
						"emitOrientation": "Speed",
						"instStartSpeed": [ 1.5, 0, 0 ],
						"simulationSpace": "World"
					},
					"x": -0.35,
					"y": 0.5,
					"z": -6.6,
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
					"name": "Cone_SurfaceRing",
					"props": {
						"alignMode": "Screen",
						"emitRate": 35,
						"maxCount": 60,
						"lifeTime": 0.8,
						"instScale": 0.4,
						"instStretch": [ 2, 0.5, 1 ],
						"emitShape": "Cone",
						"emitAngle": 90,
						"emitSurface": true,
						"emitOrientation": "Normal",
						"instStartSpeed": [ 1.5, 0, 0 ],
						"simulationSpace": "World"
					},
					"x": -2.404,
					"y": 2.904,
					"z": -0.6,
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
		}
	]
}
