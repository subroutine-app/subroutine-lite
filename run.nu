def --wrapped main [...args: string] {
    cd $env.FILE_PWD
    # With fermi-build on PATH, compile on fermi and run here. Set FERMI_BUILD_LOCAL to compile here.
    if $nu.os-info.name == 'macos' and $nu.os-info.arch == 'aarch64' and 'FERMI_BUILD_LOCAL' not-in $env and (which fermi-build | is-not-empty) {
        let built = 'aarch64-apple-darwin/release/subroutine-lite'
        ^fermi-build --gpui --env SUBROUTINE_GOOGLE_CLIENT_ID --env SUBROUTINE_GOOGLE_CLIENT_SECRET --env SUBROUTINE_MICROSOFT_CLIENT_ID --get $'($built)=target/($built)' -- cargo zigbuild --release --locked -p desktop --bin subroutine-lite --target aarch64-apple-darwin --features gpui_macos/runtime_shaders
        if $env.LAST_EXIT_CODE != 0 { exit $env.LAST_EXIT_CODE }
        ^$'target/($built)' ...$args
    } else {
        ^cargo run -r -p desktop -- ...$args
    }
    exit $env.LAST_EXIT_CODE
}
