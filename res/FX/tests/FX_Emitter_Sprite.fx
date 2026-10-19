{
	"type": "fx",
	"duration": 2,
	"cullingRadius": 2.7,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{
					"type": "emitter",
					"name": "Sheet_Animated_Loop",
					"props": {
						"alignMode": "Screen",
						"emitRate": 4,
						"maxCount": 10,
						"lifeTime": 1.2,
						"instScale": 1.3,
						"emitShape": "Sphere",
						"emitRad1": 0.45,
						"spriteSheet": "Textures/Alphas/Spritesheet_2x2.png",
						"frameCount": 4,
						"frameDivisionX": 2,
						"frameDivisionY": 2,
						"animationSpeed": 1,
						"animationLoop": true,
						"animationBlendBetweenFrames": false
					},
					"x": 0.27,
					"y": -3.27,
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
					"name": "Sheet_Animated_NoLoop_Blended",
					"props": {
						"alignMode": "Screen",
						"emitRate": 4,
						"maxCount": 10,
						"lifeTime": 1.2,
						"instScale": 1.3,
						"emitShape": "Sphere",
						"emitRad1": 0.45,
						"spriteSheet": "Textures/Alphas/Spritesheet_2x2.png",
						"frameCount": 4,
						"frameDivisionX": 2,
						"frameDivisionY": 2,
						"animationSpeed": 1,
						"animationLoop": false,
						"animationBlendBetweenFrames": true
					},
					"x": -1.5,
					"y": -1.5,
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
					"name": "Sheet_RandomFrame",
					"props": {
						"alignMode": "Screen",
						"emitRate": 4,
						"maxCount": 10,
						"lifeTime": 1.2,
						"instScale": 1.3,
						"emitShape": "Sphere",
						"emitRad1": 0.45,
						"spriteSheet": "Textures/Alphas/Spritesheet_2x2.png",
						"frameCount": 4,
						"frameDivisionX": 2,
						"frameDivisionY": 2,
						"animationSpeed": 0,
						"animationLoop": false,
						"animationBlendBetweenFrames": false
					},
					"x": -3.27,
					"y": 0.27,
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
					"name": "Sheet_SourceUVs",
					"props": {
						"alignMode": "Screen",
						"emitRate": 4,
						"maxCount": 10,
						"lifeTime": 1.2,
						"instScale": 1.3,
						"emitShape": "Sphere",
						"emitRad1": 0.45,
						"spriteSheet": "Textures/Alphas/Spritesheet_2x2.png",
						"frameCount": 4,
						"frameDivisionX": 2,
						"frameDivisionY": 2,
						"animationSpeed": 1,
						"animationUseSourceUVs": false,
						"animationBlendBetweenFrames": false
					},
					"x": 2.33,
					"y": 0.57,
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
					"name": "Sheet_PartialFrameCount",
					"props": {
						"alignMode": "Screen",
						"emitRate": 4,
						"maxCount": 10,
						"lifeTime": 1.2,
						"instScale": 1.3,
						"emitShape": "Sphere",
						"emitRad1": 0.45,
						"spriteSheet": "Textures/Alphas/Spritesheet_2x2.png",
						"frameCount": 3,
						"frameDivisionX": 2,
						"frameDivisionY": 2,
						"animationSpeed": 2,
						"animationLoop": true,
						"animationBlendBetweenFrames": false
					},
					"x": 0.57,
					"y": 2.33,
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
