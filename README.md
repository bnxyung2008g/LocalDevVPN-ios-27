# LocalDevVPN

Túnel de red local para iOS desarrollado por **BNXYUNG7**.

## Descarga

- [Descargar IPA v1.4.0 b2 (fakesigned 90296c7)](https://github.com/bnxyung2008g/LocalDevVPN-ios-27/releases/download/v1.4.0-b2-90296c7/LocalDevVPN-v1.4.0-b2-fakesigned-90296c7.ipa)
- [Ver todas las releases](https://github.com/bnxyung2008g/LocalDevVPN-ios-27/releases)

## Características

- Túnel local loopback `10.7.1.1` ↔ `10.7.0.1` compatible con X.
- Esquema `localdevvpn://` y extensión `TunnelProv` (Packet Tunnel).
- Interfaz nativa en SwiftUI para iOS 15+.
- Compilación con Xcode 27.3 e iOS 27.

## Firma

Usa los App IDs `com.jkcoxson.LocalDevVPN` y `com.jkcoxson.LocalDevVPN.TunnelProv` con **Network Extensions** habilitado. Requiere certificado de Apple Developer de paga y perfiles de aprovisionamiento para ambos IDs.

## Instalación y solución de problemas

- **Instalación**: usa SideStore o LiveContainer para instalar la IPA fakesigned.
- **"Update Required" o "must be updated by the developer"**: la build fakesigned no puede activar Network Extensions en iOS stock; instala la build firmada con certificado de paga y perfiles con Network Extensions.
- **Se queda en "Connecting"**: elimina la configuración VPN anterior en Ajustes → VPN y vuelve a abrir la app para crear una nueva.
- **Sin conexión tras conectar**: verifica que la app cliente use `10.7.1.1` / `10.7.0.1` o restablece la IP del túnel en Ajustes de LocalDevVPN.

## Créditos

Desarrollado por **BNXYUNG7**.

## Canales oficiales

- Telegram: https://t.me/projectbnxyung7
- Discord: https://discord.gg/projectbnxyung7
- YouTube: https://www.youtube.com/@bnxyung7
- WhatsApp: https://wa.me/+18096351533
