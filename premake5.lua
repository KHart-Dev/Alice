
-- 共通ワークスペース
workspace "Alice"
    architecture "x64"
    configurations { "Debug", "Release" }
    startproject "AliceEditor"

    language "C++"
    cppdialect "C++23"
    staticruntime "off"
    warnings "Default"

    -- 並列コンパイル
    multiprocessorcompile  "On"

    -- 共通の出力先
    targetdir "bin/%{cfg.buildcfg}/%{prj.name}"
    objdir "bin-int/%{cfg.buildcfg}/%{prj.name}"

    -- Windows共通設定
    filter "system:windows"
        systemversion "latest"
        defines { "ALICE_PLATFORM_WINDOWS" }
        buildoptions  {"/utf-8"}

    -- Debug設定
    filter "configurations:Debug"
        defines { "ALICE_DEBUG" }
        runtime "Debug"
        symbols "On"
        optimize "Off"

    -- Release設定
    filter "configurations:Release"
        defines { "ALICE_RELEASE","NDEBUG" }
        runtime "Release"
        symbols "On"
        optimize "On"

    filter {}

-- ========================================
-- Engine
-- ========================================
project "AliceEngine"
    location "AliceEngine"
    kind "StaticLib"

    files {
        "AliceEngine/src/**.h",
        "AliceEngine/src/**.hpp",
        "AliceEngine/src/**.cpp",
        "AliceEngine/include/**.h",
        "AliceEngine/include/**.hpp"
    }

    includedirs {
        "AliceEngine/src",
        "AliceEngine/include"
    }

-- ========================================
-- Editor
-- ========================================
project "AliceEditor"
    location "AliceEditor"
    kind "ConsoleApp"

    files {
        "AliceEditor/src/**.h",
        "AliceEditor/src/**.hpp",
        "AliceEditor/src/**.cpp"
    }

    includedirs {
        "AliceEditor/src",
        "AliceEngine/include"
    }

    links {
        "AliceEngine"
    }

-- ========================================
-- Test
-- ========================================
project "AliceTest"
    location "AliceTest"
    kind "ConsoleApp"

    files {
        "AliceTest/src/**.h",
        "AliceTest/src/**.hpp",
        "AliceTest/src/**.cpp"
    }

    includedirs {
        "AliceTest/src",
        "AliceEngine/include"
    }

    links {
        "AliceEngine"
    }
