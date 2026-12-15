// Give each placed obj_key instance a unique ID via Creation Code in the room, e.g.:
//   key_id = "underground_key1";
// If none was set, fall back to a default so testing doesn't break.
if (!variable_instance_exists(id, "key_id")) key_id = "key_default";

if (!variable_global_exists("collected_keys")) global.collected_keys = [];

// if this key was already collected before, remove it immediately
if (array_contains(global.collected_keys, key_id))
{
    instance_destroy();
}