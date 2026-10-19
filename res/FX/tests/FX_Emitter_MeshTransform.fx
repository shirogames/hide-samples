{
	"type": "fx",
	"duration": 1,
	"cullingRadius": 7,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{
					"type": "model",
					"name": "RefModel",
					"source": "Models/Tests/fbx/mesh_with_defaultTransform.fbx",
					"y": -3
				},
				{
					"type": "emitter",
					"name": "WithMeshTransform",
					"props": {
						"alignMode": "None",
						"emitRate": 20,
						"maxCount": 1,
						"lifeTime": 10,
						"emitShape": "Sphere",
						"emitRad1": 0,
						"simulationSpace": "Local",
						"applyMeshTransform": true
					},
					"children": [
						{
							"type": "model",
							"name": "mesh",
							"source": "Models/Tests/fbx/mesh_with_defaultTransform.fbx"
						}
					]
				},
				{
					"type": "emitter",
					"name": "NoMeshTransform",
					"props": {
						"alignMode": "None",
						"emitRate": 20,
						"maxCount": 1,
						"lifeTime": 10,
						"instScale": 0.01,
						"emitShape": "Sphere",
						"emitRad1": 0,
						"simulationSpace": "Local",
						"applyMeshTransform": false
					},
					"y": 3,
					"children": [
						{
							"type": "model",
							"name": "mesh",
							"source": "Models/Tests/fbx/mesh_with_defaultTransform.fbx"
						}
					]
				}
			]
		}
	]
}
