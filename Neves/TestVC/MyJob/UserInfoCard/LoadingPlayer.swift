//
//  LoadingPlayer.swift
//  Neves_Example
//
//  Created by aa on 2023/11/2.
//

import UIKit
import SVGAPlayer_Optimized

@objcMembers
class LoadingPlayer: SVGAExPlayer {
    static var svga: String { "hudloading" }
    static let size: CGSize = [60.px, 60.px * (67.0 / 100.0)]
    
    init() {
        super.init(frame: CGRect(origin: .zero, size: LoadingPlayer.size))
        userStoppedScene = .stepToLeading
        loops = 0
        isAnimated = true
        isHideWhenStopped = true
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    var isShowing: Bool {
        status != .idle && status != .stopped
    }
    
    func show() {
        play(Self.svga)
    }
    
    func hide(completion: (() -> Void)? = nil) {
        stop { _, _ in completion?() }
    }
}
