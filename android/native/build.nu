#!/usr/bin/env nu

# Builds only the isolated parser workspace; Gradle owns packaging.
def main [
    --sdk: path
    --api-level: int = 26
    --profile: string = "release"
    --local # Compile here even if fermi-build is available
    --host # Build the debug library for this machine's JVM tests instead
    ...abis: string
] {
    let remote = (not $local and $nu.os-info.name == 'macos' and (which fermi-build | is-not-empty))
    if $host {
        cd $env.FILE_PWD
        if $remote and $nu.os-info.arch == 'aarch64' {
            let library = 'debug/libsubroutine_parser_jni.dylib'
            ^fermi-build --mac --root ../.. --dir android/native --env CARGO_NET_OFFLINE --get $'aarch64-apple-darwin/($library)=target/($library)' -- cargo zigbuild --locked --target aarch64-apple-darwin
        } else {
            ^cargo build --locked --target-dir target
        }
        if $env.LAST_EXIT_CODE != 0 { error make {msg: "Host parser build failed"} }
        return
    }
    let sdk = $sdk | default ($env.ANDROID_HOME? | default $env.ANDROID_SDK_ROOT?)
    if not $remote and $sdk == null { error make {msg: "Set ANDROID_HOME or pass --sdk <Android SDK>"} }
    let ndk = if $remote { null } else { $sdk | path join ndk '29.0.14206865' }
    if not $remote and not ($ndk | path exists) { error make {msg: $"NDK 29.0.14206865 is not installed at ($ndk)"} }
    if $api_level < 21 { error make {msg: "Android API level must be at least 21"} }
    if $profile not-in [dev release] { error make {msg: "Profile must be dev or release"} }
    let abis = if ($abis | is-empty) { [arm64-v8a x86_64 armeabi-v7a x86] } else { $abis }
    for abi in $abis {
        if $abi not-in [arm64-v8a x86_64 armeabi-v7a x86] {
            error make {msg: $"Unsupported Android ABI: ($abi)"}
        }
    }
    let targets = $abis | each {|abi| [--target $abi] } | flatten
    let target_dir = $env.FILE_PWD | path join target
    let output = $target_dir | path join jniLibs $profile
    cd $env.FILE_PWD
    let triples = {
        arm64-v8a: aarch64-linux-android
        x86_64: x86_64-linux-android
        armeabi-v7a: armv7-linux-androideabi
        x86: i686-linux-android
    }
    let profile_dir = if $profile == dev { "debug" } else { "release" }
    if $remote {
        let gets = $abis | each {|abi|
            let library = $triples | get $abi | path join $profile_dir libsubroutine_parser_jni.so
            [--get $'($library)=($target_dir | path join $library)']
        } | flatten
        let env_args = if $env.CARGO_NET_OFFLINE? == 'true' { [--env CARGO_NET_OFFLINE=true] } else { [] }
        let build = $'export ANDROID_NDK_HOME="$HOME/Android/Sdk/ndk/29.0.14206865"; export ANDROID_NDK_ROOT="$ANDROID_NDK_HOME"; cargo ndk ($targets | str join " ") --platform ($api_level) build --locked --profile ($profile)'
        ^fermi-build --root ../.. --dir android/native ...$env_args ...$gets -- sh -c $build
        if $env.LAST_EXIT_CODE != 0 { error make {msg: "Native parser build failed"} }
    } else {
        with-env {ANDROID_NDK_HOME: $ndk, ANDROID_NDK_ROOT: $ndk} {
            ^cargo ndk ...$targets --platform $api_level build --locked --profile $profile --target-dir $target_dir
            if $env.LAST_EXIT_CODE != 0 { error make {msg: "Native parser build failed"} }
        }
    }
    $abis | each {|abi|
        let destination = $output | path join $abi
        mkdir $destination
        let library = $target_dir | path join ($triples | get $abi) $profile_dir libsubroutine_parser_jni.so
        cp $library $destination
        $destination | path join libsubroutine_parser_jni.so
    }
}
