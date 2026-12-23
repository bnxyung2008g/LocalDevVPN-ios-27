# Compilar LocalDevVPN

## Requisitos

- macOS con Xcode 27.3 e iOS 27 SDK.
- `ldid` para el empaquetado fakesigned (`brew install ldid`).
- Cuenta de Apple Developer de paga solo si vas a firmar la build para usar Network Extensions en un iPhone real.

## Compilación local (unsigned)

```bash
xcodebuild -resolvePackageDependencies \
  -project LocalDevVPN.xcodeproj \
  -scheme LocalDevVPN

xcodebuild archive \
  -project LocalDevVPN.xcodeproj \
  -scheme LocalDevVPN \
  -destination 'generic/platform=iOS' \
  -archivePath build/LocalDevVPN.xcarchive \
  CODE_SIGN_IDENTITY="" \
  CODE_SIGNING_REQUIRED=NO \
  CODE_SIGNING_ALLOWED=NO
```

El resultado queda en:

```
build/LocalDevVPN.xcarchive/Products/Applications/LocalDevVPN.app
```

## Empaquetado fakesigned

El workflow `ios-unsigned-ipa` de `codemagic.yaml` automatiza estos pasos:

1. Copia `LocalDevVPN.app` a `Payload/`.
2. Firma la extensión con `TunnelProv/TunnelProv.entitlements`.
3. Firma la app con `LocalDevVPN/LocalDevVPN.entitlements`.
4. Verifica el esquema `localdevvpn://`, el punto de extensión `com.apple.networkextension.packet-tunnel` y los entitlements `allow-vpn` / `packet-tunnel-provider`.
5. Genera el `.ipa`, su `.sha256` y un manifiesto.

La build fakesigned sirve para instalar con SideStore o LiveContainer, pero iOS stock muestra **Update Required** al intentar activar Network Extensions.

## Build firmada

El workflow manual `ios-signed-ipa` usa firma ad-hoc con certificado y perfiles reales. Necesitas en Codemagic:

- Certificado `.p12` de Apple Developer.
- Perfil de `com.jkcoxson.LocalDevVPN` con Network Extensions.
- Perfil de `com.jkcoxson.LocalDevVPN.TunnelProv` con Network Extensions.

## Identificadores

Configurados en `Build.xcconfig`:

- App: `com.jkcoxson.LocalDevVPN`
- Extensión: `com.jkcoxson.LocalDevVPN.TunnelProv`
- Versión: `1.4.0` (build `2`)
