#!/usr/bin/env nu

def main [
    --java-home: path
    --local # Build and test here even if fermi-build is available
] {
    if not $local and $java_home == null and $nu.os-info.name == 'macos' and (which fermi-build | is-not-empty) {
        # Fermi has its own JDK, so the whole test runs there.
        let test = 'export JAVA_HOME=/usr/lib/jvm/java SUBROUTINE_PARSER_JNI_LIBRARY="$CARGO_TARGET_DIR/debug/libsubroutine_parser_jni.so"; cargo build --locked && cargo test --locked --test jvm -- --ignored'
        ^fermi-build --root ($env.FILE_PWD | path join ../..) --dir android/native --env CARGO_NET_OFFLINE -- sh -c $test
        if $env.LAST_EXIT_CODE != 0 { error make {msg: "JVM JNI contract test failed"} }
        return
    }
    let java_home = $java_home | default $env.JAVA_HOME?
    if $java_home == null { error make {msg: "Set JAVA_HOME or pass --java-home <JDK 17+>"} }
    let target_dir = $env.FILE_PWD | path join target
    let library = match $nu.os-info.name {
        macos => "libsubroutine_parser_jni.dylib"
        windows => "subroutine_parser_jni.dll"
        _ => "libsubroutine_parser_jni.so"
    }
    cd $env.FILE_PWD
    ^cargo build --locked --target-dir $target_dir
    if $env.LAST_EXIT_CODE != 0 { error make {msg: "Host JNI build failed"} }
    with-env {
        JAVA_HOME: $java_home
        SUBROUTINE_PARSER_JNI_LIBRARY: ($target_dir | path join debug $library)
    } {
        ^cargo test --locked --target-dir $target_dir --test jvm -- --ignored
        if $env.LAST_EXIT_CODE != 0 { error make {msg: "JVM JNI contract test failed"} }
    }
}
