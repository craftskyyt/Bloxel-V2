talked = false; // tracks whether THIS visit has already triggered it

// Match this to the obj_key it's meant to collect. Set via Creation Code, e.g.:
//   target_key_id = "underground_key1";
if (!variable_instance_exists(id, "target_key_id")) target_key_id = "key_default";

image_xscale = 1.5;
image_yscale = 1.5;