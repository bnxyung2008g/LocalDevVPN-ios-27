# Arquitectura

LocalDevVPN se compone de una app contenedora y una extensión Packet Tunnel.

## Componentes

- `LocalDevVPN/LocalDevVPNApp.swift`: punto de entrada SwiftUI.
- `LocalDevVPN/ContentView.swift`: interfaz, `TunnelManager`, persistencia de configuración y manejo de estados de la VPN.
- `LocalDevVPN/Constants.swift`: claves de configuración y direcciones IP por defecto.
- `LocalDevVPN/VPNShortcuts.swift`: integración con atajos y esquema `localdevvpn://`.
- `TunnelProv/PacketTunnelProvider.swift`: extensión que aplica `NEPacketTunnelNetworkSettings` e intercambia origen/destino de los paquetes IPv4.
- `TunnelProv/CIDRValidator.swift`: validación y conversión de direcciones CIDR a máscaras de subred.

## Flujo de conexión

1. La app crea o reutiliza un `NETunnelProviderManager` con `providerBundleIdentifier` igual al bundle de la app más `.TunnelProv`.
2. Guarda las direcciones del túnel (`TunnelIfaceIP` y `TunnelPeerIP`) en `providerConfiguration` y en las opciones de `startVPNTunnel`.
3. `PacketTunnelProvider.startTunnel` lee las direcciones, configura IPv4 con ruta incluida hacia el peer y ruta por defecto excluida, y llama a `setTunnelNetworkSettings`.
4. Al completarse la configuración, la extensión inicia el bucle de lectura/escritura de paquetes y la app refleja el estado mediante notificaciones `NEVPNStatusDidChange`.

## Direcciones por defecto

- Interfaz: `10.7.1.1/32`
- Peer: `10.7.0.1/32`

El tráfico no sale a Internet: los paquetes IPv4 se reescriben localmente entre interfaz y peer.
