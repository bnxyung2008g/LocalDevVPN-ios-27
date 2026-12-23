//
//  Constants.swift
//  LocalDevVPN
//
//  Created by BNXYUNG7.
//  Copyright © 2026 BNXYUNG7. All rights reserved.
//

import Foundation

struct TunnelConstants {
    static let ifaceIPConfigurationKey = "TunnelIfaceIP"
    static let peerIPConfigurationKey = "TunnelPeerIP"

    static let defaultIfaceIP = "10.7.1.1/32"
    static let defaultPeerIP = "10.7.0.1/32"
    static let defaultAllowIntermediateAddresses = true
}
