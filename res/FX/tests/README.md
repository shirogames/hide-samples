# FX regression suite

Hand-written `.fx` covering the FX features actually used by the games, reduced to
assets that ship with this project (`res/Alphas/*`, engine shaders, `polygon`
primitives). Surveyed corpora: Farever (`C:\Projects\mog_main\res\Fx`, 1421 files)
and Spacecraft (`D:\spacecraft\res`, 267 files).

Run the whole suite against the reference libs, or just one case:

    hl main.hl regress         # -> bench/ref, bench/cur, bench/diff
    hl main.hl regress Shapes

Each sheet is 4x4 frames evenly spread over the FX duration, simulated at a fixed
1/60 step. Same `.fx` + same seed + same build must give byte-identical pixels, so
a sheet only changes when engine behaviour changes.

## Files

| File | Covers |
| --- | --- |
| `FX_Curve_Interp` | `keyMode` 0/1/2/3 (Aligned/Free/Linear/Constant), per-key `mode` overrides, bezier `prevHandle`/`nextHandle`, 1-key curve, `loop`, and curves on both sides of the 1s bake threshold (`Curve.BAKE_MAX_DURATION`) |
| `FX_Curve_Channels` | Object animation channels: `position:x/y/z`, `localPosition`, `rotation:z`, `localRotation:y`, uniform `scale`, `scale:x/z`, `visibility`, `color:h/s/l/a`, `color:r/g/b/a`, uniform `scale` on a `lookAt`, several channels on one object |
| `FX_Curve_Gradient` | `fxgradient` (`VGradient`, stops at times in seconds) on the object `color`: Linear / Constant / Cubic interpolation, alpha in the gradient, stops past the FX duration (clamped before the first one), a single stop, a gradient next to a `color:a` curve (the gradient wins), HSV color mode (the hue goes the short way, through magenta), a disabled gradient (no animation), and a gradient on the vec4 `color` param of a shader |
| `FX_Curve_Blend` | FX `parameters`, `blendMode` 1 (Blend on a parameter, with the `0`/`1` child curves), 2 (RandomBlend on `instRotation:z`), 3 (Reference by prefab path, plain and with `scale`/`offset`, incl. a deep `FXRoot.a.b.c.curve` path), `remapPath` `$param.X` and `remapPath` to another curve (on object channels *and* on emitter props, where the remap ends up wrapped in the `VMult(VConst, …)` the evaluator folds away), plus missing-parameter / dangling-path fallbacks |
| `FX_Emitter_EmitTypes` | `emitType` Infinity / InfinityRandom (`emitRateMin/Max`, `emitRateChangeDelay`) / Burst (`burstCount`, `burstDelay`, `burstParticleCount` + curve) / BurstDuration (`emitDuration`) / Duration (whose `emitRate` curve is sampled clamped to `emitDuration`, so the rate freezes instead of stopping), `delay`, `warmUpTime`, a negative `warmUpTime` next to the `delay` it is loaded as (the two cells must stay identical), `speedFactor`, `seedGroup`, `maxCount` saturation, `emitRate` curve |
| `FX_Emitter_Shapes` | `emitShape` Sphere / Box / Cone / Cylinder, `emitSurface`, `emitRad1`/`emitRad2` (incl. ring), `emitAngle` + its curve, `emitOrientation` Forward / Normal / Speed |
| `FX_Emitter_Dome` | `emitShape` Dome, a 3x3 grid of emitters scaled 2. Rows: volume, surface, surface with `emitDomeCut` 0.25 (a cap); volume cut 0.85, surface `emitDomeFlip` (a bowl), flipped volume cut 0.3; surface with `emitOrientation` Normal + a start speed, cut 1 (the full sphere), surface cut 0 (a single point at the top). The reference hide has no Dome, so this case only renders with the current build |
| `FX_Emitter_Movement` | `instStartSpeed`, `instStartWorldSpeed`, `instSpeed` (+curve), `instWorldSpeed`, `instAcceleration`, `instWorldAcceleration`, `instDampen`, `instMaxVelocity`, `instOrbitSpeed`, `instOrbitSpeedOverTime` (+curve), their `_rand` counterparts, `simulationSpace` Local vs World under a moving parent |
| `FX_Emitter_Orbit` | `instOrbitSpeed` under a tilted parent: `simulationSpace` World, and Local plain / with an offset + rotated emitter / under a scaled parent with `particleScaling: None`. A burst of 8 on a flat ring, so each Local ring must stay in its plane exactly like the World one |
| `FX_Emitter_Transform` | `instScale` (+`_rand`, +curve), `instScaleOverTime`, `instStretch` (+`_rand`, + per-axis curves), `instStretchVelocity`, `instRotation` and `instOffset` (these two combine *additively* with their curve, unlike the others which multiply), `particleScaling: None`, `followRotation`, animated emitter transform, emitter `visibility` curve |
| `FX_Emitter_Rotation` | How `instRotation` combines, drawn with `Alphas/a.png` so the orientation reads. One row per case; particles move left to right, so the x position in a row is the age (`t` 0→1). Rows: none, base 90, curve 0→360, base 90 + curve 0→90, `_rand` 45, base 90 + `_rand` 45 + curve 0→180, `_rand` 90 × an `instRotation:z:rand` curve 0→1, RandomBlend 0 / 0→180 next to a base 90 and a `_rand` 45 that it ignores, `instStretch` x2 + base 45, `alignMode: None` with X 90 + a Y curve, and `None` with `[90, 0, 20]` (Euler order). See "Rotation" below |
| `FX_Emitter_Pivot` | `instPivot`, the offset applied *before* the particle rotation, in the same row layout as `FX_Emitter_Rotation`. Rows: no pivot + a 0→360 rotation curve (the reference), pivot x 0.3 with that curve (the particle circles its position), the same with `instOffset` instead (which the rotation does not move), pivot + offset, pivot + a static base 90, pivot + an additive `instPivot:x` curve, `instPivot_rand`, and pivot + `instStretch` (the pivot is scaled and stretched with the particle) |
| `FX_Emitter_Upgrade` | Old format upgrade paths the other cases do not render (see the *Upgrade paths* table of `main.hl upgrade`): a particle shader float with a base other than 1 (`curve * k`) and a vec2 with one animated component, two same named curves (a disabled `instScale` before the enabled one, two enabled `instRotation:z`), a RandomBlend with a `_rand` next to it and a random start speed after it (the unused random slot), a RandomBlend start speed curve over the FX time, a negative `lifeTimeRand`, a scale blended on an FX parameter with a `_rand`, a speed curve remapped on a parameter, additive offset and pivot curves, orbit and scale multipliers with curves, and a `:rand` curve |
| `FX_Emitter_Align` | `alignMode` None / Screen / Speed / Axis, `alignLockAxis` X / Y / Z, `enableSort` off, `sortMode` Depth / Instance |
| `FX_Emitter_Sprite` | `spriteSheet` + `frameCount`, `frameDivisionX/Y`, `animationSpeed` (incl. 0 = random frame), `animationLoop`, `animationBlendBetweenFrames`, `animationUseSourceUVs`, frame count smaller than the grid |
| `FX_Emitter_Color` | `useRandomColor` + `randomColor1/2`, `useRandomGradient` + `randomGradient` (multi-stop, Linear and Constant interpolation, `isVertical`), `hrt.shader.GradientMapLife`, `ParticleColorRandom`, `ParticleFade`, emitter `color:h/s/l` curves, additive + `emissive` with an animated `EmissiveMult` |
| `FX_Emitter_Templates` | Several particle templates under one emitter, non-quad primitives (disc, sphere), `trails` as a particle template (with its own `material` *and* `shader`, which must not leak onto the quad particles next to it), a standalone animated `trails`, emitter scaled to 0, a disabled template sibling, `CullingContainer` |
| `FX_Emitter_Collision` | `useCollision`: the particles bounce on the Z=0 plane of the emitter's parent. Each row is an object holding a ground strip on that plane and an emitter 0.47 above it, shooting along X with a local `instAcceleration` gravity; the plane is seen edge-on. Rows: `elasticity` 1 / 0.5 / 0 (slides), `killOnCollision` 1 / 0.5 (drawn from the emitter random), 1 with a SpawnOnDeath sub-emitter (the kill goes through the death path), a fixed `instSpeed` into the ground (only the accumulated speed bounces, so it stays on the plane), and no collision last (falls through, out of the sheet). Written by `tools/gen_collision_tests.py` |
| `FX_Emitter_Collision_World` | The same rows in `simulationSpace: World`. Nothing moves, so the sheet must match `FX_Emitter_Collision` (within `--tol`) |
| `FX_Emitter_Collision_Space` | The plane is the parent's, in both spaces. Local / World pairs: a tilted ground with the emitter turned back level (the two rows must match), a ground moving up and down and a ground rocking about Y (Local particles are carried along, World ones keep their trajectory and the moving plane hits them). Then a ground scaled in Z, and an emitter under the plane (the particles are pushed onto it) |
| `FX_Emitter_SubEmitter` | Sub-emitters (`emitter > emitter`), `subEmitterKind` SpawnOnDeath and Follow (one sub-emitter instance per live particle), one and two sub-emitters, sub-emitter with zero scale |
| `FX_Shader_Anim` | Animated shader params: `Float`, `Vec2` via `:x`/`:y`, `Vec4` colour via `:h/:s/:l/:a`; shader on a leaf mesh, on a parent object (applies to the whole subtree), under a `material`, and on a batched particle template; a non-animated shader on the emitter node itself (its props have to reach the shader instance, not just the animated ones), a shader under the `material` of a particle template (found by the emitter's recursive scan); gradient texture param; a legacy capitalised curve name (see finding 3) |
| `FX_Shader_ParticleFade` | A particle shader param over the particle life, the common alpha fade (`h3d.shader.AlphaMult`), in the same row layout as `FX_Emitter_Rotation` (x = age). Rows: no shader (the reference), `alpha` 1 × a 1→0 curve, `alpha` 0.6 × a bezier 0→1→0 curve (the curve is scaled by the value), constant-key steps on a shader under the `polygon` template, and a constant 0.3 with no curve |
| `FX_Shader_Target` | `ShaderTarget`: two targets sharing a `tag` (only the higher `priority` applies), a disabled target that would otherwise win the tag, an untagged target (always applies, with an animated shader param), a tag with a single candidate, and a shader parented straight to the target instead of to an object under it (see finding 5). Needs the stand-in mesh, see "Harness constraints" |
| `FX_Swarm` | `Swarm` in world space and in `relativeToRoot` space under the same animated parent, under a scaled parent (with `randScale`, the `*Random` / `*Noise` params and `objectSelfSin`), with an explicit element template, with `autoTrackRotation`, and with a single element |
| `FX_Struct_Events` | `loop` / `end` events with and without `duration` (loop window), transform on the `fx` node itself, nested animated objects, `lookAt`, `billboard`, `enabled: false` subtree, `editorOnly` subtree, `enabled: false` curve |
| `FX_Struct_Light` | Animated lights, the one `ObjectAnimation.additionalProperies` path: `PointLight` (`power`, `range`, `size`, `color:r/g/b` and `color:h/s/l`), `SpotLight` (`power`, `range`, `angle`, `fallOff`), `DirLight` (`power`, `color`), a light under an animated parent, a light with no curve at all (no animation is built for it), and an `enabled: false` light whose `power` curve must stay dark |
| `FX_Struct_LookAt` | `lookAt`: at the camera, at a named `target` that moves, `faceTargetForward`, `constantScreenSize` (both the `lockAxis` and the no-`lockAxis` branch scale differently), `lockAxis` X / Y / Z under a rotating parent (the locked path works in parent space), an emitter under a `lookAt`; `billboard` plain, `IsAbsolute`, `LockZ` |
| `FX_Trails` | Standalone `trails` swept by a rotating parent: `startWidth`/`endWidth`, `lifetime`, `uvMode` EStretch / ETileFixed / ETileFollow / ELifetime with `uvStretch` and `uvRepeat` EMod / EMirror / EClamp, `useColor` + `color`, `orientation: Up`, `minSpeed`/`maxSpeed` gating with a coarse `framerate`, `useScale` under an animated scale, `useMagnification` + `magnificationRefDist`, `constantSpeedZ` |
| `FX_Struct_Override` | `reference` and `subFX` `overrides` (`hrt.prefab.Diff.apply`): patching a prop, patching a nested shader's `props`, replacing a curve's `keys`, deleting a child (`null`), addressing the *n*th same-named sibling (`B@1`), reordering (`@index`), adding a new child. One case has `editMode: "Override"`, one has only `overrides` — both must apply, `editMode` is editor-only. Target is `Ref_Override.fx` |
| `FX_Struct_SubFX` | `subFX` at t=0, with `time` + `duration` + full transform, with `loop`, disabled; `reference` to a `.prefab` with animated `scale`/`visibility`, and a reference under an animated parent |
| `FX_SubFX_Child` | Target of `FX_Struct_SubFX`; also a valid standalone sheet |
| `FX_SubFX_Speed` | `subFX` `speed`: 1, 0.5 (still playing at 2s), 2 (done at 0.5s), 2 with `time` 0.6 (the delay is in parent time: plays 0.6→1.1s), 0.5 with `loop` (the loop window is in child time), and 2 on `Ref_SubFX_Speed`, which holds the child at 0.5 — speeds compose, so that cell must match the speed 1 one |
| `Ref_SubFX_Speed` | Target of `FX_SubFX_Speed` (not a sheet) |
| `Ref_Override` | Target of `FX_Struct_Override` (not a sheet of its own: the runner only picks up `FX_*`). Two same-named siblings on purpose |
| `FX_GPU_RandomMesh` | `gpuemitter` (`Local`, `sphereSpawn`, no speed) with a `mesh_multi.fbx` template carrying `hrt.shader.ParticleRandomMesh` (NegY, 3 cells, recenter): each particle draws one of the three pieces, centered on the particle. Needs the template's `meshToModel` / `modelToMesh` on the GPU particle shader |
| `FX_GPU_RandomMesh_NoShader` | Same with the shader disabled: every particle draws the whole mesh, the baseline for `FX_GPU_RandomMesh` |
| `FX_Degenerate` | Duplicate sibling names, `maxCount: 0`, `emitRate: 0`, `lifeTime: 0`, emitter with no template, `editorOnly` emitter, curve extending far past the FX duration, curve named after no known channel, dangling curve reference, undeclared `$param`, FX-level `cullingDistance` override, and the stale `source` / `blendFactor` keys Spacecraft leaves on FX roots (nothing reads them, the FX must not try to load the `source`) |
| `FX_Degenerate_Empty` | FX with only `duration` + `cullingRadius` and no children (Farever ships these, e.g. `Combat/Hits/Hit_NULL.fx`) |

## Deliberately not covered

Game-specific or non-FX prefabs that appear inside the games' `.fx` but are tested
elsewhere: `gradmat`, `advancedDecal`, `materialSelector`, `sound` /
`soundParameterCurve`, `animEvent`, `constraint`, `model` (needs `.fbx`),
`water`/`lake` / `waterPolygon`, `gpuemitter` beyond the `FX_GPU_*` cases (see
finding 6), `rfx.impactFrame` / `rfx.screenShaderGraph`,
`lightProbe`, `coveragePolygon`, `PropsCustomizer`, `emissiveFresnel` /
`innerFresnels`, and the games' own `shaders/*.hx` / `*.shgraph`.

`alignLockAxis: ScreenZ` exists in the engine but is used by neither game.
Material `overrides` (`[{ pname: "PBR/emissive", value: … }]`) is a `Material`
feature, not an FX one.

## Harness constraints

An emitter whose particle is a plain quad has no `polygon` template at all, only the
`material`: with no template `EmitterObject` falls back to the very same `Quad(0)`
primitive, and the material still reaches the batch through the recursive scan the
emitter does over its own children. A `polygon` is only written out when the particle
needs something that fallback cannot give — another shape, or a transform of its own.

Shaders referenced by class name need `"isInstance": true` here. Farever omits it
and still resolves them, because the game's resource pipeline can load the shader
source; this project has no such pipeline, so the prefab must take the "concrete
shader class" path instead. The classes are kept from DCE by `src/fxbench/Shaders.hx`.

Prefab types register themselves from a static initializer (`Prefab.register("Swarm", …)`),
so a type nothing references from code is dropped by DCE and its nodes silently load as
plain prefabs — the sheet then looks *almost* right, which is worse than an error. That
bit `Swarm`, `ShaderTarget` and `CullingContainer`. `common.hxml` now keeps the whole
`hrt.prefab` / `hrt.prefab.fx` / `hrt.prefab.l3d` packages (the recursive form can't be
used: `hrt.prefab.rfx` doesn't compile against this heaps).

A `ShaderTarget` does nothing until a game hands the FX the object to shade
(`FX.setTarget`). `FxCapture` stands in for the game: an FX that contains shader targets
gets one unlit, textured sphere at the origin, set as the target before `make`. Shader
targets are the only reason the capture clones the prefab by hand instead of letting
`make` do it — the target has to be set before the FX is instanciated.

Every other sheet draws unlit quads (`mode: BeforeTonemapping`), so only `FX_Struct_Light`
needs lit geometry: one big `mode: PBR` ground plane with a near-black albedo
(`color: [0.06, 0.06, 0.06, 1]`). The scene's own fixed key light (`FxScene.setupScene`)
otherwise saturates the plane and the FX lights become invisible.

## Units gotcha

`rotation:x/y/z` and `localRotation:*` curves are authored in **turns**, not degrees:
`FX.getObjAnimations` passes `scale = 360` to `makeVector` (via Haxe optional-argument
skipping, so `uniform` keeps its default). Farever agrees — 638 of its 666 rotation
keys have |value| <= 2. `instRotation:*` on an emitter is a different code path and
*is* in degrees.

## Rotation

This is how `instRotation` (and every `Rotation` / `Offset` / `Pivot` instance param) is evaluated per axis (`Emitter.makeParam`), in **degrees**, with the curve sampled on normalized particle life:

    angle(t) = base + rand * r [* randCurve(t)] + curve(t)

* `r` is uniform in [-1, 1] and drawn once per particle, so the random part is a fixed offset for the particle's whole life (unless a `:rand` curve scales it).
* The curve is **added**, not multiplied as it is for the other params (speed, scale, ...). A curve 0→90 on a base of 90 goes 90→180.
* `instRotation:z:rand` multiplies the random part only, so the spread grows or shrinks over life.
* A RandomBlend curve (`blendMode: 2`) **replaces the whole value**: `lerp(curve0(t), curve1(t), r01)`. The base value and `_rand` are dropped without a warning.
* Particle rotation is applied after scale/stretch in particle space (a stretched particle rotates as a rigid shape) and before `instOffset` (the offset is not rotated). `instPivot` is the other way round, applied before the rotation and the scale, so it *is* rotated and scaled: the particle swings around its position at the pivot distance times its scale. `instOffset` is not scaled by `instScale` / `instStretch`.
* Euler order is X, then Y, then Z, about fixed axes (`h3d.Matrix.initRotation`).
* With `alignMode: Screen`, a positive Z turns the particle **clockwise** on screen: `screenRot` flips Y to point down.

## Engine findings from the survey

The first three were bugs and are fixed in `D:/hide` (the suite covers them so they stay
fixed); the rest are left as-is and only locked in.

1. **Fixed — a single uniform `rotation` curve crashed.** The uniform branch of
   `FX.makeVector` returned a raw `VMult(curve, VConst(360))`, which
   `Evaluator.getVector` rejects with `"need optimization"`. The per-axis path gets
   away with it because its `VMult`s sit inside a `VVector` and go through `getFloat`.
   Now built with `Evaluator.vMult`, which folds the scale into a flat `VCurveT`.
   Covered by `FX_Curve_Channels` (`RotationUniform`).

2. **Fixed — runtime-spawned sub-emitters were never reseeded.** `EmitterObject`'s
   constructor does `randomSeed = Std.random(0xFFFFFF)`, and `FXAnimation.setRandSeed`
   only walks the emitters that exist at init time; sub-emitters are created later, so
   they kept an unseeded seed and the whole FX was non-reproducible. Both spawn sites
   (`Follow` and `SpawnOnDeath`) now call
   `emitter.setRandSeed(randomSeed + subEmitterSeed++)`, deriving a reproducible seed
   from the parent without disturbing the parent's own random stream.
   Covered by `FX_Emitter_SubEmitter`.

3. **Fixed — `emitOrientation: Random` used the global RNG.** It called
   `hxd.Math.srand` instead of the emitter's seeded `random`. Now uses `random.srand`.
   Covered by `FX_Emitter_Shapes` (`Orientation_Random`).

4. **Fixed — curve lookup was case sensitive.** `Curve.getCurve` / `getCurves` /
   `findCurve` compared curve names to the shader param (or animated field) name
   exactly. The FX editor shows those names capitalized, so a Farever migration script
   (SVN r25536, "FX now use EmissiveMult instead of SHADER_Emissive graph") renamed
   `EmissivePower` curves to `Power` while correctly renaming the prop to `power` —
   silently killing the emissive animation of **2081 curves across 689 `.fx`**.
   Lookup now folds case (`Curve.sameName`). Measured over Farever, Northgard 2,
   Spacecraft and Wartales, those 2081 curves are the *only* bindings the change
   alters, and no shader in the four projects (1312 hxsl + 175 shgraph) declares two
   params differing only by case. `FX_Shader_Anim` keeps a `Power` curve next to a
   `power` one; both must animate.

   `tools/fix-emissive-power.js` can still normalise the Farever data (line-local
   rename, only under `hrt.shader.EmissiveMult`) but is no longer required.

5. **Open — a shader parented straight to a `ShaderTarget` is silently dropped.**
   `ShaderTargetObj.apply` empties the target's children and only re-adds the
   `Shader` / `Material` / `MaterialSelector` it finds *one level down*, under the
   `Object3D` children. A shader authored as a direct child of the `ShaderTarget`
   therefore never reaches the target object. `FX_Shader_Target` keeps one
   (`ShaderNotUnderAnObject_Dropped`) next to the working nesting, so the day this
   changes the sheet changes with it.

6. **Worked around — GPU emitters use the global RNG.** `GPUEmitterObject` fills
   its particle buffer with `hxd.Math.random()`, which HL seeds from the clock, so
   two runs of the same `.fx` gave different sheets. `FxScene` now reseeds the
   global RNG with `--seed` before instanciating, which makes the `FX_GPU_*` sheets
   reproducible. The spawn/simulation compute shaders randomize off `global.time`,
   which the pinned timestep keeps deterministic. Only a few `gpuemitter` cases so
   far.

7. **Open — a misspelt `@:s` enum silently falls back to the default.**
   `Macros.enumOrNullByName` catches the `createByName` failure and returns the
   field's default (or the enum's first constructor). So `"uvMode": "Stretch"` on a
   `trails` — `EStretch` is the constructor — loads as `EStretch` anyway and looks
   right, while `"Tile Fixed"` would too. The first draft of `FX_Emitter_Templates`
   here had exactly that typo and rendered identically; `FX_Trails` now spells every
   `uvMode` / `uvRepeat` out. Nothing tells an author their value was dropped.
