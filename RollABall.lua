--all the includes

include "BTDSTD.lua"
include "Vulfix.lua"

include "C:/GameDev/Libraries/SDL.lua"
include "C:/GameDev/Libraries/FMT.lua"
include "C:/GameDev/Libraries/GLM.lua"

include "C:/GameDev/Libraries/VKBootstrap.lua"
include "C:/GameDev/Libraries/VMA.lua"
include "C:/GameDev/Libraries/Volk.lua"

include "C:/GameDev/Libraries/STB.lua"

include "C:/GameDev/Libraries/Assimp.lua"

include "C:/GameDev/Libraries/ImGUI.lua"

include "C:/GameDev/Libraries/Jolt.lua"

---A remake of the Unity Roll A Ball sample project
project "RollABall"
location "RollABall"
kind "ConsoleApp"
language "C++"
targetdir ("bin/%{cfg.buildcfg}-%{cfg.system}-%{cfg.architecture}")
objdir ("bin/%{cfg.buildcfg}-%{cfg.system}-%{cfg.architecture}/Game")


files 
{
---base code
"%{prj.location}/includes/**.h",
"%{prj.location}/src/**.c",
"%{prj.location}/includes/**.hpp",
"%{prj.location}/src/**.cpp",

--volk
VOLK_REQUIRE_ADD_FILE_HEADER,
VOLK_REQUIRE_ADD_FILE_SRC,

--Vk Bootstrap
VK_BOOTSTRAP_REQUIRE_ADD_FILE_HEADER,
VK_BOOTSTRAP_REQUIRE_ADD_FILE_HEADER_DISPATCH,
VK_BOOTSTRAP_REQUIRE_ADD_FILE_SRC,

--ImGUI
IMGUI_SOURCE_ADD_FILE_IMGUI,
IMGUI_SOURCE_ADD_FILE_IMGUI_DRAW,
IMGUI_SOURCE_ADD_FILE_IMGUI_TABLES,
IMGUI_SOURCE_ADD_FILE_IMGUI_WIDGETS,
IMGUI_SOURCE_ADD_FILE_IMGUI_IMPL_VULKAN,
IMGUI_SOURCE_ADD_FILE_IMGUI_IMPL_SDL2,
IMGUI_SOURCE_ADD_FILE_IMGUI_DEMO,

}

includedirs 
{
---base code
"%{prj.location}/includes",

"BTDSTD/includes",
"Vulfix/includes",

FMT_INCLUDE_DIR,

SDL_INCLUDE_DIR,

GLM_INCLUDE_DIR,

VMA_INCLUDE_DIR,
VK_BOOTSTRAP_INCLUDE_DIR,
VOLK_INCLUDE_DIR,
GetLatestVulkanSDKIncludeDir(),

STB_INCLUDE_DIR,

ASSIMP_INCLUDE_DIR,
ASSIMP_DRACO_INCLUDE_FEATURE,
ASSIMP_CONFIG_INCLUDE,

JOLT_INCLUDE_DIR,

IMGUI_INCLUDE_DIR,
}

defines
{
VOLK_REQUIRED_DEFINE_NO_VK_PROTOTYPES,

GLM_REQUIRED_DEFINE_FORCE_DEPTH_ZERO_TO_ONE,
GLM_REQUIRED_DEFINE_FORCE_RADIANS,
GLM_REQUIRED_DEFINE_FORCE_EXPERIMENTAL,

"JPH_DOUBLE_PRECISION",
}


flags
{
"MultiProcessorCompile",
"NoRuntimeChecks",
}


buildoptions
{
    FMT_RQUIRED_BUILD_FLAG_UTF8
}

links
{
    "BTDSTD",
    "Vulfix"
}


--platforms
filter "system:windows"
    cppdialect "C++20"
    staticruntime "On"
    systemversion "latest"


defines
{
"Window_Build",
VOLK_REQUIRED_DEFINE_WINDOWS_USE_KHR,
"Desktop_Build",
}

links 
{
   -- "ProjecktSwerve",
   -- "KARModFrameWork"  
}

filter "system:linux"
    cppdialect "C++17"
    staticruntime "On"
    systemversion "latest"


defines
{
"Linux_Build",
VOLK_REQUIRED_DEFINE_LINUX_USE_KHR,
"Desktop_Build",
}


    filter "system:mac"
    cppdialect "C++17"
    staticruntime "On"
    systemversion "latest"


defines
{
"MacOS_Build",
VOLK_REQUIRED_DEFINE_MAC_USE_KHR,
"Desktop_Build",
}

--configs
filter "configurations:Debug"
    defines "BTD_DEBUG"
    symbols "On"

    links
    {
        ASSIMP_LINK_PATH_DEBUG,
        ASSIMP_DRACO_LINK_PATH_DEBUG,
        ASSIMP_ZLIB_LINK_PATH_DEBUG,
        SDL_LINK_PATH_DEBUG,
        JOLT_LINK_PATH_DEBUG,
    }

    includedirs 
    {
        
        SDL_CONFIG_INCLUDE_DEBUG
    }

    defines
    {
        "JPH_FLOATING_POINT_EXCEPTIONS_ENABLED",
        "JPH_PROFILE_ENABLED",
        "JPH_DEBUG_RENDERER",
        "JPH_OBJECT_STREAM",
        "JPH_FLOATING_POINT_EXPERIMENTAL",
        "JPH_ENABLE_VOLUMETRIC_CHEAP_WATER"
    }

filter "configurations:Release"
    defines "BTD_RELEASE"
    optimize "On"

    links
{
   ASSIMP_LINK_PATH_RELEASE,
    ASSIMP_DRACO_LINK_PATH_RELEASE,
    ASSIMP_ZLIB_LINK_PATH_RELEASE,
   SDL_LINK_PATH_RELEASE,
   JOLT_LINK_PATH_RELEASE,
}

includedirs 
    {        
        SDL_CONFIG_INCLUDE_RELEASE
    }

    defines
    {
        "JPH_FLOATING_POINT_EXCEPTIONS_ENABLED",
        "JPH_PROFILE_ENABLED",
        "JPH_DEBUG_RENDERER",
        "JPH_OBJECT_STREAM",
        "JPH_FLOATING_POINT_EXPERIMENTAL",
        "JPH_ENABLE_VOLUMETRIC_CHEAP_WATER"
    }

filter "configurations:Dist"
    defines "BTD_DIST"
    optimize "On"

    links
    {
       ASSIMP_LINK_PATH_DIST,
    ASSIMP_DRACO_LINK_PATH_DIST,
    ASSIMP_ZLIB_LINK_PATH_DIST,
       SDL_LINK_PATH_DIST,
       JOLT_LINK_PATH_DIST,
    }

    includedirs 
    {
       SDL_CONFIG_INCLUDE_DIST,
       
    }

    defines
    {
        "JPH_OBJECT_STREAM",
        "JPH_FLOATING_POINT_EXPERIMENTAL",
        "JPH_ENABLE_VOLUMETRIC_CHEAP_WATER"
    }


defines
{
"NDEBUG",
}

flags
{
"LinkTimeOptimization",
}