components {
  id: "explosion"
  component: "/weapons/explosion.script"
}
components {
  id: "particles"
  component: "/effects/explosion.particlefx"
}
embedded_components {
  id: "collisionobject"
  type: "collisionobject"
  data: "type: COLLISION_OBJECT_TYPE_TRIGGER\n"
  "mass: 0.0\n"
  "friction: 0.0\n"
  "restitution: 0.0\n"
  "group: \"trigger\"\n"
  "mask: \"player\"\n"
  "mask: \"level\"\n"
  "mask: \"trigger\"\n"
  "embedded_collision_shape {\n"
  "  shapes {\n"
  "    shape_type: TYPE_SPHERE\n"
  "    position {\n"
  "    }\n"
  "    rotation {\n"
  "    }\n"
  "    index: 0\n"
  "    count: 1\n"
  "    id: \"outline\"\n"
  "  }\n"
  "  data: 120.0\n"
  "}\n"
  ""
}
embedded_components {
  id: "sound4"
  type: "sound"
  data: "sound: \"/assets/sfx/explosion4.wav\"\n"
  ""
}
embedded_components {
  id: "sprite"
  type: "sprite"
  data: "default_animation: \"bam!\"\n"
  "material: \"/builtins/materials/sprite.material\"\n"
  "textures {\n"
  "  sampler: \"texture_sampler\"\n"
  "  texture: \"/assets/particles/effects.atlas\"\n"
  "}\n"
  ""
  position {
    z: 10.0
  }
  scale {
    x: 2.0
    y: 2.0
  }
}
embedded_components {
  id: "sound1"
  type: "sound"
  data: "sound: \"/assets/sfx/explosion1.wav\"\n"
  ""
}
embedded_components {
  id: "sound2"
  type: "sound"
  data: "sound: \"/assets/sfx/explosion2.wav\"\n"
  ""
}
embedded_components {
  id: "sound3"
  type: "sound"
  data: "sound: \"/assets/sfx/explosion3.wav\"\n"
  ""
}
