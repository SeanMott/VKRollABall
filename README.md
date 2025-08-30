# VKRollABall
A remake of the Unity Roll A Ball project in Vulkan, Jolt Physics and C++

## Why?

It would be good test of a custom engine and was part of a month challenge. I've done this a few times. It always get messy.

## What Is included?

- Vulkan 1.0 support so it can run anywhere.
- 3D rendering with a custom mesh format.
- Jolt physics integration (it's over kill but the code can be used elsewhere).
- 2D text rendering for scores.
- pause menu and title screen.
- Custom ECS.
- Multithreaded rendering into several command buffers.

## Building

The build system uses Cythe, which is a scripting language that compiles down to Premake or Cmake for building the final exe.

## Libraries

### Basic Vulkan Stuff
- [Vulkan SDK](https://www.vulkan.org/)
- [VK Bootstrap](https://github.com/charles-lunarg/vk-bootstrap)
- [Volk]()
- [Vulkan Memory Allocator]()

### Rendering A Window and Basic Math
- [SDL 3]() | windowing and input
- [GLM]() | math

### Loading Images and raw meshes
- [STB Image]() | load raw images to be placed as textures
- [Assimp]() | We load the raw meshes and convert them into a custom format for later loading.

### Logging And Dev Tools
- [FMT]() | console logging
- [ImGUI]() | classic for the dev tools