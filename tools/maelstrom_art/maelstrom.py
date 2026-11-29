# Blender 5.1, headless: blender -b -P maelstrom.py -- <workdir> stills|loop  (then post.py; see there)
# The maintainer's painted hammer (hammer.png) as a flat card; five jagged lightning arcs orbit it in 3D,
# in front of and behind the card. stills: the hammer, then each arc alone at its fixed place (cut by the
# card); loop: every arc moving at random (seamless, 96 frames), arcs only. Seeded: the same every time.
import bpy, math, random, sys, os

args = sys.argv[sys.argv.index("--") + 1:]
work = args[0]
MODE = args[1] if len(args) > 1 else "loop"  # loop: the moving 5-stack sheet; stills: hammer + one still arc per stack
FRAMES, SIZE = 96, 256
CENTER = (0.06, 0.08)  # the hammer head on the 2x2 card

bpy.ops.wm.read_factory_settings(use_empty=True)
sc = bpy.context.scene
for eng in ("BLENDER_EEVEE", "BLENDER_EEVEE_NEXT"):
    try:
        sc.render.engine = eng
        break
    except TypeError:
        pass
sc.render.resolution_x = sc.render.resolution_y = SIZE
sc.render.film_transparent = True
sc.render.image_settings.file_format = "PNG"
sc.render.image_settings.color_mode = "RGBA"
sc.view_settings.view_transform = "Standard"
sc.frame_start, sc.frame_end = 0, FRAMES - 1
sc.render.fps = 24
# motion blur on the moving arcs (keys run past both ends so the seam blurs the same as the rest)
sc.render.use_motion_blur = True
sc.render.motion_blur_shutter = 0.5
if hasattr(sc, "eevee") and hasattr(sc.eevee, "motion_blur_steps"):
    sc.eevee.motion_blur_steps = 8

# camera
cam_data = bpy.data.cameras.new("cam")
cam_data.type = "ORTHO"
cam_data.ortho_scale = 2.45
cam = bpy.data.objects.new("cam", cam_data)
cam.location = (0, 0, 10)
sc.collection.objects.link(cam)
sc.camera = cam

# the painted card (unlit, alpha from the image)
bpy.ops.mesh.primitive_plane_add(size=2)
card = bpy.context.active_object
mat = bpy.data.materials.new("card")
mat.use_nodes = True
nt = mat.node_tree
nt.nodes.clear()
tex = nt.nodes.new("ShaderNodeTexImage")
tex.image = bpy.data.images.load(os.path.join(work, "hammer.png"))
emit = nt.nodes.new("ShaderNodeEmission")
transp = nt.nodes.new("ShaderNodeBsdfTransparent")
mix = nt.nodes.new("ShaderNodeMixShader")
out = nt.nodes.new("ShaderNodeOutputMaterial")
nt.links.new(tex.outputs["Color"], emit.inputs["Color"])
nt.links.new(tex.outputs["Alpha"], mix.inputs[0])
nt.links.new(transp.outputs[0], mix.inputs[1])
nt.links.new(emit.outputs[0], mix.inputs[2])
nt.links.new(mix.outputs[0], out.inputs["Surface"])
if hasattr(mat, "surface_render_method"):
    mat.surface_render_method = "DITHERED"
card.data.materials.append(mat)

def emission(name, color, strength):
    m = bpy.data.materials.new(name)
    m.use_nodes = True
    n = m.node_tree
    n.nodes.clear()
    e = n.nodes.new("ShaderNodeEmission")
    e.inputs["Color"].default_value = (*color, 1)
    e.inputs["Strength"].default_value = strength
    o = n.nodes.new("ShaderNodeOutputMaterial")
    n.links.new(e.outputs[0], o.inputs["Surface"])
    return m

blue = emission("bolt", (0.02, 0.45, 0.95), 2.2)
core = emission("core", (1.0, 1.0, 1.0), 3.0)

# Random arcs: each has its own tilt that sways, its own speed and direction (whole turns per loop,
# so the loop is seamless), and lives and dies on its own schedule; while alive its shape jumps
# between variants at an uneven pace. Everything is seeded: the same render every time.
def set_linear(obj):
    act = obj.animation_data and obj.animation_data.action
    if not act:
        return
    curves = getattr(act, "fcurves", None)
    if curves is None:  # 5.x layered actions
        curves = [fc for layer in act.layers for strip in layer.strips
                  for bag in strip.channelbags for fc in bag.fcurves]
    for fc in curves:
        for kp in fc.keyframe_points:
            kp.interpolation = "LINEAR"

def bolt_points(rnd, span, radius):
    """The painting's style: a flowing arc with a few sharp kinks, thick in the middle, sharp tips."""
    pts, a = [], 0.0
    bend = rnd.uniform(-0.12, 0.12)  # some arcs spiral in or out
    dr = 0.0
    while a <= span:
        t = a / span
        if rnd.random() < 0.25:
            dr = rnd.uniform(-0.09, 0.09)  # a kink
        else:
            dr *= 0.4
        r = radius + bend * (t - 0.5) + dr
        w = (0.25 + 0.95 * math.sin(math.pi * t)) * rnd.uniform(0.8, 1.15)
        pts.append((r * math.cos(a), r * math.sin(a), rnd.uniform(-0.05, 0.05), w))
        a += math.radians(9) * rnd.uniform(0.6, 1.5)
    pts[0] = (*pts[0][:3], 0.05); pts[-1] = (*pts[-1][:3], 0.05)
    return pts

def spurs(rnd, pts):
    """Short thorny forks off the arc, pointing outward and forward, like the painted claws."""
    out = []
    for i in range(2, len(pts) - 2):
        if rnd.random() < 0.22:
            x, y, z, w = pts[i]
            nx, ny = pts[i + 1][0] - x, pts[i + 1][1] - y
            r = math.hypot(x, y) or 1
            side = rnd.choice([1, -1])
            ox, oy = x / r * side, y / r * side
            L = rnd.uniform(0.08, 0.2)
            p1 = (x + (ox * 0.6 + nx * 2) * L, y + (oy * 0.6 + ny * 2) * L, z + rnd.uniform(-0.03, 0.03), w * 0.5)
            p2 = (p1[0] + (ox + nx * 3) * L * 0.6, p1[1] + (oy + ny * 3) * L * 0.6, p1[2], 0.04)
            out.append([(x, y, z, w * 0.8), p1, p2])
    return out

def make_curve(name, pts, bevel, material, parent):
    cu = bpy.data.curves.new(name, "CURVE")
    cu.dimensions = "3D"
    cu.bevel_depth = bevel
    cu.bevel_resolution = 2
    sp = cu.splines.new("POLY")
    sp.points.add(len(pts) - 1)
    for i, p in enumerate(pts):
        sp.points[i].co = (p[0], p[1], p[2], 1)
        sp.points[i].radius = p[3]
    ob = bpy.data.objects.new(name, cu)
    ob.data.materials.append(material)
    ob.parent = parent
    sc.collection.objects.link(ob)
    return ob

def schedule(rnd):
    """Per frame: the variant shown, or None (gone). Alive 6-22 frames, gone 2-12, the shape
    changes every 1-4 frames."""
    out, f, alive = [], 0, rnd.random() < 0.7
    while f < FRAMES:
        n = rnd.randint(6, 22) if alive else rnd.randint(2, 12)
        v, left = rnd.randrange(VARIANTS), 0
        for _ in range(n):
            if alive and left <= 0:
                v, left = (v + rnd.randint(1, VARIANTS - 1)) % VARIANTS, rnd.randint(1, 4)
            out.append(v if alive else None)
            left -= 1
        f += n
        alive = not alive
    return out[:FRAMES]

VARIANTS, ARCS = 6, 5
arc_objs, rigs = {}, {}
master = random.Random(7)
for k in range(ARCS):
    rnd = random.Random(1000 + k)
    tilt = bpy.data.objects.new(f"tilt{k}", None)
    tilt.location = (CENTER[0], CENTER[1], 0)
    sc.collection.objects.link(tilt)
    spin = bpy.data.objects.new(f"spin{k}", None)
    spin.parent = tilt
    sc.collection.objects.link(spin)
    bx, bz = math.radians(rnd.uniform(55, 80)), math.radians(rnd.uniform(-60, -10))
    sway, sway_n, ph = math.radians(rnd.uniform(6, 18)), rnd.choice([1, 2, 3]), rnd.uniform(0, 6.28)
    turns = rnd.choice([1, 1, 2, -1, -2])
    wob, wob_n = math.radians(rnd.uniform(10, 35)), rnd.choice([2, 3, 5])
    off = rnd.uniform(0, 6.28)
    for f in range(-3, FRAMES + 4):
        t = f / FRAMES
        tilt.rotation_euler = (bx + sway * math.sin(6.283 * sway_n * t + ph), 0,
                               bz + sway * 0.6 * math.cos(6.283 * sway_n * t + ph))
        tilt.keyframe_insert("rotation_euler", frame=f)
        spin.rotation_euler = (0, 0, off + 6.283 * turns * t + wob * math.sin(6.283 * wob_n * t + ph))
        spin.keyframe_insert("rotation_euler", frame=f)
    set_linear(tilt); set_linear(spin)
    rigs[k] = (tilt, spin, bx, bz)
    sched = schedule(rnd)
    radius = rnd.uniform(0.9, 1.08)
    for v in range(VARIANTS):
        vr = random.Random(k * 100 + v)
        pts = bolt_points(vr, math.radians(vr.uniform(70, 150)), radius)
        # only the white-hot core is rendered; the cyan edge and blue glow are added in post.py
        obs = [make_curve(f"a{k}v{v}c", pts, 0.022, core, spin)]
        for j, sp_pts in enumerate(spurs(vr, pts)):
            obs.append(make_curve(f"a{k}v{v}s{j}c", sp_pts, 0.018, core, spin))
        arc_objs.setdefault(k, {})[v] = obs
        for ob in obs:
            for f in range(-3, FRAMES + 4):
                ob.hide_render = sched[f % FRAMES] != v
                ob.keyframe_insert("hide_render", frame=f)

if MODE == "stills":
    os.makedirs(os.path.join(work, "layers"), exist_ok=True)
    sc.frame_set(0)
    every = [ob for k in arc_objs for v in arc_objs[k] for ob in arc_objs[k][v]]
    for ob in every:
        ob.animation_data_clear()
        ob.hide_render = True
    sc.render.filepath = os.path.join(work, "layers", "hammer.png")
    bpy.ops.render.render(write_still=True)
    # the card cuts the arcs that pass behind it (holdout), so each arc is a layer over the hammer
    nt = card.data.materials[0].node_tree
    hold = nt.nodes.new("ShaderNodeHoldout")
    mix = [n for n in nt.nodes if n.type == "MIX_SHADER"][0]
    nt.links.new(hold.outputs[0], mix.inputs[2])
    # each stack's arc on its own fifth of the ring, the rings at varied tilts
    for k, (tilt, spin, bx, bz) in rigs.items():
        tilt.animation_data_clear(); spin.animation_data_clear()
        tilt.rotation_euler = (math.radians(62 + 6 * (k % 3)), 0, math.radians(-35 + 12 * ((k * 2) % 5 - 2)))
        spin.rotation_euler = (0, 0, math.radians(72 * k + 20))
    for k in arc_objs:
        for ob in every:
            ob.hide_render = True
        for ob in arc_objs[k][0]:
            ob.hide_render = False
        sc.render.filepath = os.path.join(work, "layers", f"arc{k + 1}.png")
        bpy.ops.render.render(write_still=True)
else:
    nt = card.data.materials[0].node_tree
    hold = nt.nodes.new("ShaderNodeHoldout")
    mix = [n for n in nt.nodes if n.type == "MIX_SHADER"][0]
    nt.links.new(hold.outputs[0], mix.inputs[2])
    sc.render.filepath = os.path.join(work, "frames", "f_")
    bpy.ops.render.render(animation=True)
print("RENDER DONE", sc.render.engine)
