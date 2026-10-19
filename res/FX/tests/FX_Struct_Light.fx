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
					"type": "polygon",
					"name": "ground",
					"kind": 0,
					"args": [ 0 ],
					"scaleX": 12,
					"scaleY": 12,
					"children": [
						{
							"type": "material",
							"name": "material",
							"props": { "PBR": { "mode": "PBR", "blend": "None", "shadows": false, "culling": "None", "colorMask": 255, "depthTest": "Less" } },
							"color": [ 0.06, 0.06, 0.06, 1 ]
						}
					]
				},
				{
					"type": "light",
					"name": "Point_PowerRange",
					"kind": "Point",
					"x": -3,
					"y": -3,
					"z": 1.2,
					"color": 16777215,
					"power": 4,
					"range": 3,
					"size": 0.3,
					"zNear": 0.2,
					"children": [
						{
							"type": "curve",
							"name": "power",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 1, "value": 8, "mode": 2 },
								{ "time": 2, "value": 1, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "range",
							"keys": [
								{ "time": 0, "value": 1.2, "mode": 2 },
								{ "time": 2, "value": 4.5, "mode": 2 }
							]
						}
					]
				},
				{
					"type": "light",
					"name": "Point_ColorHSL",
					"kind": "Point",
					"x": 3,
					"y": -3,
					"z": 1.2,
					"color": 16711680,
					"power": 5,
					"range": 3.5,
					"size": 0.3,
					"zNear": 0.2,
					"children": [
						{
							"type": "curve",
							"name": "color:h",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 2, "value": 300, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "color:s",
							"keys": [
								{ "time": 0, "value": 1, "mode": 2 },
								{ "time": 2, "value": 0.2, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "color:l",
							"keys": [
								{ "time": 0, "value": 0.5, "mode": 3 }
							]
						}
					]
				},
				{
					"type": "light",
					"name": "Point_SizeAndRGB",
					"kind": "Point",
					"x": -3,
					"y": 3,
					"z": 1.2,
					"color": 16777215,
					"power": 6,
					"range": 3.5,
					"size": 0.1,
					"zNear": 0.2,
					"children": [
						{
							"type": "curve",
							"name": "size",
							"keys": [
								{ "time": 0, "value": 0.05, "mode": 2 },
								{ "time": 2, "value": 1.6, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "color:r",
							"keys": [
								{ "time": 0, "value": 0.2, "mode": 2 },
								{ "time": 2, "value": 1, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "color:g",
							"keys": [
								{ "time": 0, "value": 1, "mode": 2 },
								{ "time": 2, "value": 0.4, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "color:b",
							"keys": [
								{ "time": 0, "value": 0.4, "mode": 3 }
							]
						}
					]
				},
				{
					"type": "light",
					"name": "Spot_AngleFallOff",
					"kind": "Spot",
					"x": 3,
					"y": 3,
					"z": 3.5,
					"rotationY": 90,
					"color": 5636095,
					"power": 6,
					"range": 6,
					"angle": 40,
					"fallOff": 30,
					"zNear": 0.2,
					"children": [
						{
							"type": "curve",
							"name": "angle",
							"keys": [
								{ "time": 0, "value": 15, "mode": 2 },
								{ "time": 2, "value": 70, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "fallOff",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 2, "value": 60, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "range",
							"keys": [
								{ "time": 0, "value": 6, "mode": 3 }
							]
						},
						{
							"type": "curve",
							"name": "power",
							"keys": [
								{ "time": 0, "value": 3, "mode": 2 },
								{ "time": 2, "value": 9, "mode": 2 }
							]
						}
					]
				},
				{
					"type": "object",
					"name": "MovingLightParent",
					"z": 1.2,
					"children": [
						{
							"type": "curve",
							"name": "position:x",
							"keys": [
								{ "time": 0, "value": -2.5, "mode": 2 },
								{ "time": 2, "value": 2.5, "mode": 2 }
							]
						},
						{
							"type": "light",
							"name": "Point_UnderAnimatedParent",
							"kind": "Point",
							"color": 65280,
							"power": 5,
							"range": 2.5,
							"size": 0.2,
							"zNear": 0.2
						}
					]
				},
				{
					"type": "light",
					"name": "Point_Disabled",
					"kind": "Point",
					"enabled": false,
					"y": -5,
					"z": 1.2,
					"color": 16711935,
					"power": 8,
					"range": 4,
					"size": 0.3,
					"zNear": 0.2,
					"children": [
						{
							"type": "curve",
							"name": "power",
							"keys": [
								{ "time": 0, "value": 8, "mode": 3 }
							]
						}
					]
				},
				{
					"type": "light",
					"name": "Dir_PowerAndColor",
					"kind": "Directional",
					"rotationX": -35,
					"rotationY": 40,
					"color": 3407718,
					"power": 0.4,
					"children": [
						{
							"type": "curve",
							"name": "power",
							"keys": [
								{ "time": 0, "value": 0, "mode": 2 },
								{ "time": 2, "value": 0.8, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "color:h",
							"keys": [
								{ "time": 0, "value": 200, "mode": 2 },
								{ "time": 2, "value": 40, "mode": 2 }
							]
						},
						{
							"type": "curve",
							"name": "color:s",
							"keys": [
								{ "time": 0, "value": 0.8, "mode": 3 }
							]
						},
						{
							"type": "curve",
							"name": "color:l",
							"keys": [
								{ "time": 0, "value": 0.5, "mode": 3 }
							]
						}
					]
				},
				{
					"type": "light",
					"name": "Point_NoCurve",
					"kind": "Point",
					"y": 5,
					"z": 1.2,
					"color": 16750848,
					"power": 6,
					"range": 3,
					"size": 0.3,
					"zNear": 0.2
				}
			]
		}
	]
}
