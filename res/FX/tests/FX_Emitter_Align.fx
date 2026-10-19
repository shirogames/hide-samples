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
					"name": "Align_None",
					"props": {
						"alignMode": "None",
						"emitRate": 12,
						"maxCount": 30,
						"lifeTime": 1,
						"instScale": 0.75,
						"instStretch": [ 1.6, 0.5, 1 ],
						"emitShape": "Sphere",
						"emitRad1": 0.5,
						"emitOrientation": "Normal",
						"instStartSpeed": [ 0.45, 0, 0 ]
					},
					"x": -1.09,
					"y": -4.35,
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
					"name": "Align_Screen",
					"props": {
						"alignMode": "Screen",
						"emitRate": 12,
						"maxCount": 30,
						"lifeTime": 1,
						"instScale": 0.75,
						"instStretch": [ 1.6, 0.5, 1 ],
						"emitShape": "Sphere",
						"emitRad1": 0.5,
						"emitOrientation": "Normal",
						"instStartSpeed": [ 0.45, 0, 0 ]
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
					"name": "Align_Speed",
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
					"x": -4.35,
					"y": -1.09,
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
					"name": "Align_Axis_LockY",
					"props": {
						"alignMode": "Axis",
						"alignLockAxis": "Y",
						"emitRate": 12,
						"maxCount": 30,
						"lifeTime": 1,
						"instScale": 0.75,
						"instStretch": [ 1.6, 0.5, 1 ],
						"emitShape": "Sphere",
						"emitRad1": 0.5,
						"emitOrientation": "Normal",
						"instStartSpeed": [ 0.45, 0, 0 ]
					},
					"x": 1.37,
					"y": -1.89,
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
					"name": "Align_Axis_LockX",
					"props": {
						"alignMode": "Axis",
						"alignLockAxis": "X",
						"emitRate": 12,
						"maxCount": 30,
						"lifeTime": 1,
						"instScale": 0.75,
						"instStretch": [ 1.6, 0.5, 1 ],
						"emitShape": "Sphere",
						"emitRad1": 0.5,
						"emitOrientation": "Normal",
						"instStartSpeed": [ 0.45, 0, 0 ]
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
					"type": "emitter",
					"name": "Align_Axis_LockZ",
					"props": {
						"alignMode": "Axis",
						"alignLockAxis": "Z",
						"emitRate": 12,
						"maxCount": 30,
						"lifeTime": 1,
						"instScale": 0.75,
						"instStretch": [ 1.6, 0.5, 1 ],
						"emitShape": "Sphere",
						"emitRad1": 0.5,
						"emitOrientation": "Normal",
						"instStartSpeed": [ 0.45, 0, 0 ]
					},
					"x": -1.89,
					"y": 1.37,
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
					"name": "Sort_Disabled",
					"props": {
						"alignMode": "Screen",
						"enableSort": false,
						"emitRate": 25,
						"maxCount": 60,
						"lifeTime": 1.2,
						"instScale": 0.8,
						"emitShape": "Sphere",
						"emitRad1": 0.6
					},
					"x": 2.16,
					"y": 0.54,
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
					"name": "Sort_Depth",
					"props": {
						"alignMode": "Screen",
						"enableSort": true,
						"sortMode": "Depth",
						"emitRate": 25,
						"maxCount": 60,
						"lifeTime": 1.2,
						"instScale": 0.8,
						"emitShape": "Sphere",
						"emitRad1": 0.6
					},
					"x": 0.54,
					"y": 2.16,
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
					"name": "Sort_Instance",
					"props": {
						"alignMode": "Screen",
						"enableSort": true,
						"sortMode": "Instance",
						"emitRate": 25,
						"maxCount": 60,
						"lifeTime": 1.2,
						"instScale": 0.8,
						"emitShape": "Sphere",
						"emitRad1": 0.6
					},
					"x": 2.16,
					"y": 2.16,
					"children": [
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
