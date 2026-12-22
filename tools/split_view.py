"""The split-screen view of Eyes of Liberty in a render config tree (tools/datatree.py).

The game's "default" view clears the whole window before its post processing, so the last view drawn is the
only one left on screen. "eol_split" is the same view without that clear: the first view of a split screen is
drawn as "default" (its clear paints the gaps black), the others as "eol_split".

Only one mod's render config is in the game at a time, so every mod that ships one carries the view: Enhanced
Visuals (tools/build.py), Eyes of Liberty (tools/build_render.py) and Photo Mode (tools/build_sky.py). The
render setting "eol_split" tells the Lua it is there, as asking the engine for a view it doesn't have ends the
game.
"""
import copy

import datatree

NAME = "eol_split"
SKY_TARGETS = "mask self_illumination light_accumulation"


def drop_clears(layers):
    """Takes the clear off every layer that draws to the view's output."""
    count = 0
    for layer in layers:
        for branch in ("pass", "fail"):
            if isinstance(layer.get(branch), list):
                count += drop_clears(layer[branch])
        if layer.get("render_targets") == "output_rt" and "clear_flags" in layer:
            del layer["clear_flags"]
            count += 1
    return count


def add_split(tree):
    """Adds the view, made from "default" as the tree has it: call it after every other change."""
    layers = copy.deepcopy(tree["layer_configs"]["default"])
    if drop_clears(layers) < 1:
        raise SystemExit("the default view clears nothing: the game's render config changed")
    tree["layer_configs"][NAME] = layers
    view = copy.deepcopy(tree["viewports"]["default"])
    view["layer_config"] = NAME
    tree["viewports"][NAME] = view
    tree["render_settings"][NAME] = True
    return tree


def build(vanilla, sky):
    """The game's render config with the view, and with sky, the clear past the level the skies need."""
    tree = datatree.decode(vanilla)
    if datatree.encode(tree) != vanilla:
        raise SystemExit("the render config doesn't round-trip; the game may have changed")
    if sky:
        clear = tree["layer_configs"]["default"][0]
        assert clear["name"] == "clear_pass" and clear["render_targets"] == SKY_TARGETS
        clear["render_targets"] = "albedo normal " + SKY_TARGETS
    data = datatree.encode(add_split(tree))
    back = datatree.decode(data)
    assert back == tree and datatree.encode(back) == data
    return data
