{
	"type": "fx",
	"duration": 5,
	"cullingRadius": 3,
	"children": [
		{
			"type": "gpuemitter",
			"name": "gpuemitter",
			"rate": 4,
			"maxCount": 8,
			"minLifeTime": 2,
			"maxLifeTime": 3,
			"minSize": 1,
			"maxSize": 1,
			"mode": "Local",
			"speedMode": "None",
			"minStartSpeed": 0.01,
			"maxStartSpeed": 0.01,
			"children": [
				{
					"type": "sphereSpawn",
					"name": "sphereSpawn",
					"minRadius": 1,
					"maxRadius": 2
				},
				{
					"type": "model",
					"name": "mesh_multi",
					"source": "Models/Tests/fbx/mesh_multi.fbx",
					"children": [
						{
							"type": "shader", "enabled": false,
							"name": "ParticleRandomMesh",
							"source": "hrt.shader.ParticleRandomMesh",
							"props": {
								"axis": "NegY",
								"cellCount": 3,
								"cellSize": 2,
								"recenter": true
							}
						}
					]
				}
			]
		},
		{
			"type": "model",
			"name": "mesh_multi",
			"source": "Models/Tests/fbx/mesh_multi.fbx"
		}
	]
}
