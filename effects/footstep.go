components {
  id: "fade"
  component: "/effects/fade.script"
  properties {
    id: "sprite"
    value: "#sprite"
    type: PROPERTY_TYPE_URL
  }
}
embedded_components {
  id: "sprite"
  type: "sprite"
  data: "default_animation: \"footstep\"\n"
  "material: \"/builtins/materials/sprite.material\"\n"
  "textures {\n"
  "  sampler: \"texture_sampler\"\n"
  "  texture: \"/assets/objects/step.atlas\"\n"
  "}\n"
  ""
}
