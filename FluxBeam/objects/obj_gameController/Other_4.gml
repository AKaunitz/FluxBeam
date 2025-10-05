


if (!variable_instance_exists(id, "fx_layer_name")) fx_layer_name = "FX";


var _fx_id = layer_get_id(fx_layer_name);
if (_fx_id == -1) {
    _fx_id = layer_create(10, fx_layer_name);
}

fx_layer_name = layer_get_name(_fx_id);


if (!layer_exists("Instances")) {
    layer_create(0, "Instances");
}


