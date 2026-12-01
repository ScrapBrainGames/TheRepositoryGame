components {
  id: "barrier"
  component: "/levels/pieces/barrier.script"
}
components {
  id: "saloon"
  component: "/levels/pieces/saloon.script"
}
components {
  id: "z_static"
  component: "/utilities/z_static.script"
}
embedded_components {
  id: "sprite"
  type: "sprite"
  data: "default_animation: \"square_sharp_32\"\n"
  "material: \"/builtins/materials/sprite.material\"\n"
  "textures {\n"
  "  sampler: \"texture_sampler\"\n"
  "  texture: \"/assets/placeholders/placeholders.atlas\"\n"
  "}\n"
  ""
  scale {
    x: 4.0
    y: 4.0
  }
}
embedded_components {
  id: "collisionobject"
  type: "collisionobject"
  data: "type: COLLISION_OBJECT_TYPE_STATIC\n"
  "mass: 0.0\n"
  "friction: 0.1\n"
  "restitution: 0.0\n"
  "group: \"level\"\n"
  "mask: \"bullets\"\n"
  "mask: \"player\"\n"
  "mask: \"pellets\"\n"
  "embedded_collision_shape {\n"
  "  shapes {\n"
  "    shape_type: TYPE_BOX\n"
  "    position {\n"
  "    }\n"
  "    rotation {\n"
  "    }\n"
  "    index: 0\n"
  "    count: 3\n"
  "    id: \"outline\"\n"
  "  }\n"
  "  data: 64.0\n"
  "  data: 64.0\n"
  "  data: 10.0\n"
  "}\n"
  ""
}
