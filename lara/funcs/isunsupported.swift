//
//  isunsupported.swift
//  lara
//
//  Created by ruter on 30.03.26.
//

import UIKit
import Darwin

func devicemachine() -> String {
    var sysinfo = utsname()
    uname(&sysinfo)

    let mirror = Mirror(reflecting: sysinfo.machine)
    return mirror.children.reduce("") { identifier, element in
        guard let value = element.value as? Int8, value != 0 else { return identifier }
        return identifier + String(UnicodeScalar(UInt8(value)))
    }
}

func isunsupported() -> Bool {
    let v = ProcessInfo.processInfo.operatingSystemVersion

    if v.majorVersion != 27 {
        return true
    }

    // Terminus support is tied to exact device and OS build pairs, not just
    // an iOS version range. The profile table in Terminus is authoritative.
    if !tm_is_supported_device() {
        return true
    }

    if isdebugged() {
        return true
    }

    return false
}
