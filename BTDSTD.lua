--all the includes

include "C:/GameDev/Libraries/FMT.lua"


---A library for common standard library stuff for Bytes The Dust
project "BTDSTD"
location "BTDSTD"
kind "StaticLib"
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

}

includedirs 
{
---base code
"%{prj.location}/includes",

FMT_INCLUDE_DIR,
GLM_INCLUDE_DIR,
}

defines
{
GLM_REQUIRED_DEFINE_FORCE_DEPTH_ZERO_TO_ONE,
GLM_REQUIRED_DEFINE_FORCE_RADIANS,
GLM_REQUIRED_DEFINE_FORCE_EXPERIMENTAL,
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


--platforms
filter "system:windows"
    cppdialect "C++20"
    staticruntime "On"
    systemversion "latest"


defines
{
"Window_Build",
"Desktop_Build",
}

links 
{

}

filter "system:linux"
    cppdialect "C++17"
    staticruntime "On"
    systemversion "latest"


defines
{
"Linux_Build",
"Desktop_Build",
}


    filter "system:mac"
    cppdialect "C++17"
    staticruntime "On"
    systemversion "latest"


defines
{
"MacOS_Build",
"Desktop_Build",
}

--configs
filter "configurations:Debug"
    defines "BTD_DEBUG"
    symbols "On"

    links
    {

    }

    includedirs 
    {

    }

    defines
    {

    }

filter "configurations:Release"
    defines "BTD_RELEASE"
    optimize "On"

    links
{

}

includedirs 
    {        

    }

    defines
    {

    }

filter "configurations:Dist"
    defines "BTD_DIST"
    optimize "On"

    links
    {

    }

    includedirs 
    {
       
    }

    defines
    {

    }


defines
{
"NDEBUG",
}

flags
{
"LinkTimeOptimization",
}