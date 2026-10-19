{
	"type": "fx",
	"duration": 2,
	"cullingRadius": 7,
	"children": [
		{
			"type": "object",
			"name": "FXRoot",
			"children": [
				{
					"type": "object",
					"name": "Pivot_Default",
					"x": -4.5,
					"y": -2,
					"children": [
						{
							"type": "curve",
							"name": "rotation:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 2, "value": 2, "mode": 2 }
							]
						},
						{
							"type": "trails",
							"name": "Default_Stretch",
							"x": 1,
							"startWidth": 0.3,
							"endWidth": 0.3,
							"lifetime": 0.5,
							"minSpeed": 0,
							"uvMode": "EStretch",
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
									"diffuseMap": "Textures/Alphas/Gradient_Cyl.jpg"
								}
							]
						}
					]
				},
				{
					"type": "object",
					"name": "Pivot_Taper",
					"x": -1.5,
					"y": -2,
					"children": [
						{
							"type": "curve",
							"name": "rotation:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 2, "value": 2, "mode": 2 }
							]
						},
						{
							"type": "trails",
							"name": "Taper_LongLife",
							"x": 1,
							"startWidth": 0.5,
							"endWidth": 0.02,
							"lifetime": 1.5,
							"minSpeed": 0,
							"uvMode": "EStretch",
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
									"diffuseMap": "Textures/Alphas/Gradient_Cyl.jpg"
								}
							]
						}
					]
				},
				{
					"type": "object",
					"name": "Pivot_TileFixed",
					"x": 1.5,
					"y": -2,
					"children": [
						{
							"type": "curve",
							"name": "rotation:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 2, "value": 2, "mode": 2 }
							]
						},
						{
							"type": "trails",
							"name": "UV_TileFixed_Mod",
							"x": 1,
							"startWidth": 0.3,
							"lifetime": 1,
							"minSpeed": 0,
							"uvMode": "ETileFixed",
							"uvStretch": 0.4,
							"uvRepeat": "EMod",
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
									"diffuseMap": "Textures/Alphas/Gradient_Cyl.jpg"
								}
							]
						}
					]
				},
				{
					"type": "object",
					"name": "Pivot_TileFollow",
					"x": 4.5,
					"y": -2,
					"children": [
						{
							"type": "curve",
							"name": "rotation:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 2, "value": 2, "mode": 2 }
							]
						},
						{
							"type": "trails",
							"name": "UV_TileFollow_Mirror",
							"x": 1,
							"startWidth": 0.3,
							"lifetime": 1,
							"minSpeed": 0,
							"uvMode": "ETileFollow",
							"uvStretch": 0.4,
							"uvRepeat": "EMirror",
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
									"diffuseMap": "Textures/Alphas/Gradient_Cyl.jpg"
								}
							]
						}
					]
				},
				{
					"type": "object",
					"name": "Pivot_Lifetime",
					"x": -4.5,
					"y": 2,
					"children": [
						{
							"type": "curve",
							"name": "rotation:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 2, "value": 2, "mode": 2 }
							]
						},
						{
							"type": "trails",
							"name": "UV_Lifetime_Clamp_Colored",
							"x": 1,
							"startWidth": 0.3,
							"lifetime": 1,
							"minSpeed": 0,
							"uvMode": "ELifetime",
							"uvRepeat": "EClamp",
							"useColor": true,
							"color": -32768,
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
									"diffuseMap": "Textures/Alphas/Gradient_Cyl.jpg"
								}
							]
						}
					]
				},
				{
					"type": "object",
					"name": "Pivot_OrientationUp",
					"x": -1.5,
					"y": 2,
					"children": [
						{
							"type": "curve",
							"name": "rotation:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 2, "value": 2, "mode": 2 }
							]
						},
						{
							"type": "trails",
							"name": "Orientation_Up",
							"x": 1,
							"startWidth": 0.4,
							"lifetime": 1,
							"minSpeed": 0,
							"uvMode": "EStretch",
							"orientation": 1,
							"orientationUpAxisX": 0,
							"orientationUpAxisY": 0,
							"orientationUpAxisZ": 1,
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
									"diffuseMap": "Textures/Alphas/Gradient_Cyl.jpg"
								}
							]
						}
					]
				},
				{
					"type": "object",
					"name": "Pivot_SpeedGated",
					"x": 1.5,
					"y": 2,
					"children": [
						{
							"type": "curve",
							"name": "rotation:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 1 },
								{ "time": 1, "value": 0.15, "mode": 1 },
								{ "time": 2, "value": 2.4, "mode": 1 }
							]
						},
						{
							"type": "trails",
							"name": "Framerate_SpeedGated",
							"x": 1,
							"startWidth": 0.3,
							"lifetime": 1,
							"minSpeed": 3,
							"maxSpeed": 8,
							"framerate": 6,
							"uvMode": "EStretch",
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
									"diffuseMap": "Textures/Alphas/Gradient_Cyl.jpg"
								}
							]
						}
					]
				},
				{
					"type": "object",
					"name": "Pivot_ScaleAndMagnification",
					"x": 4.5,
					"y": 2,
					"children": [
						{
							"type": "curve",
							"name": "rotation:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 2, "value": 2, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "scale",
							"keys": [
								{ "time": 0, "value": 0.4, "mode": 2 },
								{ "time": 2, "value": 1.2, "mode": 2 }
							]
						},
						{
							"type": "trails",
							"name": "UseScale_Magnified",
							"x": 1,
							"startWidth": 0.3,
							"lifetime": 1,
							"minSpeed": 0,
							"useScale": true,
							"useMagnification": true,
							"magnificationRefDist": 6,
							"uvMode": "EStretch",
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
									"diffuseMap": "Textures/Alphas/Gradient_Cyl.jpg"
								}
							]
						}
					]
				},
				{
					"type": "object",
					"name": "Pivot_ConstantSpeed",
					"z": -2.5,
					"children": [
						{
							"type": "curve",
							"name": "rotation:z",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 2, "value": 2, "mode": 2 }
							]
						},
						{
							"type": "trails",
							"name": "ConstantSpeed_Z",
							"x": 1.5,
							"startWidth": 0.3,
							"lifetime": 1.2,
							"minSpeed": 0,
							"uvMode": "EStretch",
							"constantSpeedZ": -1.5,
							"children": [
								{
									"type": "material",
									"name": "material",
									"props": { "PBR": { "mode": "BeforeTonemapping", "blend": "Add", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
									"diffuseMap": "Textures/Alphas/Gradient_Cyl.jpg"
								}
							]
						}
					]
				}
			]
		}
	]
}
