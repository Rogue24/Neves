//
//  EMLLogger.swift
//  Neves_Example
//
//  Created by Emily Huang on 2023/11/27.
//

import Foundation

// MARK: - 本地调试日志
func EML_DebugLog(_ msg: Any...) {
    _EML_DebugLog(msg)
}

// PS：防止搞乱，不使用重载了
private func _EML_DebugLog(_ msg: [Any]) {
    JPrint(msg)
}
