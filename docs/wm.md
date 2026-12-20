# Window lifecycle

1. Window init

```lua
wm.window.new("my_window")
wm.window.set_size("my_window", 500, 250)
wm.window.set_title("my_window", "My window")
```

2. Widgets init

```lua
wm.text.add("my_window", "text", "Hello, world!")

local function on_click_callback()
	print("Button clicked!")
end

wm.button.add("my_window", "button", "Click me!")
wm.button.set_callback("my_window", "button", "on_click", on_click_callback)
```

3. Callbacks

Automatically invoked by the game (don't forget to set callback functions via `set_callback`).

4. Finalization (destroy)

```lua
wm.window.delete("my_window")
```
