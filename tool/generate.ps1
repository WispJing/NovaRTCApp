$ErrorActionPreference = 'Stop'
Push-Location (Split-Path $PSScriptRoot)
try {
    $source = Resolve-Path '../NovaRTC/novartc-server/src/main/proto'
    New-Item -ItemType Directory -Force -Path lib/proto | Out-Null
    protoc "--plugin=protoc-gen-dart=$PSScriptRoot\protoc-gen-dart.bat" "--proto_path=$source" --dart_out=lib/proto ChatMessage.proto
    if ($LASTEXITCODE) { throw 'Dart 协议生成失败' }
} finally {
    Pop-Location
}
