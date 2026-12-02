//
//  EMProxyWrwapper.swift
//  SideStore
//
//  Created by Magesh K on 22/02/26.
//  Copyright © 2026 SideStore. All rights reserved.
//

import Foundation
private import em_proxy

// `em_proxy` 是 Swift 模块(由 Dependencies/em_proxy 的 em_proxy-swift target 生成),
// 对外只暴露 em_proxy.swift 里的两个包装函数。Rust 导出的 C 符号
// (start_emotional_damage / stop_emotional_damage) 不会经由该 Swift 模块转出,
// 写成 em_proxy.start_emotional_damage 会报 "module 'em_proxy' has no member named ..."。
public func startEMProxy(bind_addr: String) {
    #if targetEnvironment(simulator)
    debugLog("startEMProxy(\(bind_addr)) is no-op on simulator")
    #else
    em_proxy.start_em_proxy(bind_addr: bind_addr)
    #endif
}

public func stopEMProxy() {
    #if targetEnvironment(simulator)
    debugLog("stopEMProxy() is no-op on simulator")
    #else
    em_proxy.stop_em_proxy()
    #endif
}
