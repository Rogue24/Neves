//
//  FamilyNameplateView.swift
//  Neves_Example
//
//  Created by aa on 2025/7/11.
//

import UIKit
import SnapKit
import Kingfisher

@objcMembers
class FamilyNameplateView: UIView {
    static private var baseBgSize: CGSize {
        [41.0, 20.0]
    }
    
    static var baseViewSize: CGSize {
        [(4.5 + baseBgSize.width), baseBgSize.height]
    }
    
    static func baseViewSize(titleWidth: CGFloat) -> CGSize {
        var size = baseViewSize
        size.width = (20 + 2 + titleWidth + 8).clamped(min: size.width)
        return size
    }
    
    static var baseTitleFont: UIFont { .systemFont(ofSize: 9, weight: .semibold) }
    
    private var bgLeading: CGFloat { 4.5 * scale }
    private var titleFont: UIFont { .systemFont(ofSize: 9 * scale, weight: .semibold) }
    private var titleLeading: CGFloat { (20 + 2) * scale }
    private var titleTrailing: CGFloat { -8 * scale }
    private var titleMinWidth: CGFloat { (Self.baseViewSize.width - 20 - 2 - 8) * scale } // 标题最小宽度 = 总体最小宽度 - 徽章宽 - 左间距 - 右间距
    private var titleMaxWidth: CGFloat { 100 * scale } // 标题最大宽度（9.12.0）
    
    /// 视图高度（在`Masonry`或`SnapKit`中不用设置宽度，内部自适应，但设置的高度必须和该值保持一致！）
    var viewH: CGFloat = 20.0 {
        didSet {
            guard viewH != oldValue else { return }
            scale = viewH / Self.baseViewSize.height
        }
    }
    
    /// 视图当前尺寸
    var viewSize: CGSize {
        [viewW, viewH]
    }
    
    /// 视图最小尺寸
    var minSize: CGSize {
        [Self.baseViewSize.width * scale, viewH]
    }
    
    private var viewW: CGFloat = 0.0 {
        didSet {
            guard viewW != oldValue else { return }
            
            let x = bgLeading
            let bgImgWidth = ((viewW - x) / scale).clamped(min: Self.baseBgSize.width)
            
            bgImgView.bounds = [0, 0, bgImgWidth, Self.baseBgSize.height]
            bgImgView.frame = [Env.isRTL ? 0 : x, 0, viewW - x, viewH]
        }
    }
    
    private var scale: CGFloat = 1.0 {
        didSet {
            guard scale != oldValue else { return }
            
            bgImgView.transform = CGAffineTransform(scaleX: scale, y: scale)
            
            titleLabel.font = titleFont
            titleLabel.snp.updateConstraints { make in
                make.leading.equalTo(titleLeading)
                make.trailing.equalTo(titleTrailing)
                make.width.greaterThanOrEqualTo(titleMinWidth)
                make.width.lessThanOrEqualTo(titleMaxWidth)
            }
        }
    }
    
    private var isUseOldStyle: Bool = false {
        didSet {
            guard isUseOldStyle != oldValue else { return }
            badgeView.snp.remakeConstraints { make in
                if isUseOldStyle {
                    make.edges.equalToSuperview()
                } else {
                    make.leading.top.bottom.equalToSuperview()
                    make.width.equalTo(badgeView.snp.height)
                }
            }
        }
    }
    
    private let bgImgView = UIImageView()
    private let badgeView = UIImageView()
    private let titleLabel = UILabel()
    
    init(viewH: CGFloat = 20.0) {
        super.init(frame: .zero)
        self.viewH = viewH
        self.scale = viewH / Self.baseViewSize.height
        setupUI()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        self.viewH = 20.0
        self.scale = viewH / Self.baseViewSize.height
        setupUI()
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        viewW = bounds.width
    }
}

private extension FamilyNameplateView {
    func setupUI() {
        clipsToBounds = false
        
        bgImgView.contentMode = .scaleToFill
        bgImgView.transform = CGAffineTransform(scaleX: scale, y: scale)
        addSubview(bgImgView)
        
        badgeView.contentMode = .scaleToFill
        addSubview(badgeView)
        badgeView.snp.makeConstraints { make in
            make.leading.top.bottom.equalToSuperview()
            make.width.equalTo(badgeView.snp.height)
        }
        
        titleLabel.textAlignment = .center
        titleLabel.font = titleFont
        addSubview(titleLabel)
        titleLabel.snp.makeConstraints { make in
            make.centerY.equalToSuperview()
            make.leading.equalTo(titleLeading)
            make.trailing.equalTo(titleTrailing)
            make.width.greaterThanOrEqualTo(titleMinWidth)
            make.width.lessThanOrEqualTo(titleMaxWidth)
        }
    }
    
    func resizableBgImage(_ image: UIImage?) -> UIImage? {
        guard let image else { return nil }
        return image.resizableImage(withCapInsets: UIEdgeInsets(
            top: 0,
            left: image.size.width * 0.4,
            bottom: 0,
            right: image.size.width * 0.4
        ), resizingMode: .stretch)
    }
}

// MARK: - UI 更新方法
extension FamilyNameplateView {
    func updateUI(bgUrl: String, badgeUrl: String, titleColor: String, title: String) {
        isUseOldStyle = false
        
        bgImgView.image = nil
        if let url = URL(string: bgUrl) {
            KingfisherManager.shared.retrieveImage(with: url) { [weak self] result in
                guard case let .success(value) = result else { return }
                guard let kUrl = value.originalSource.url, kUrl == url else { return }
                Task { @MainActor [weak self] in
                    guard let self else { return }
                    self.bgImgView.image = self.resizableBgImage(value.image)
                }
            }
        }
        
        badgeView.kf.setImage(with: URL(string: badgeUrl))
        
        titleLabel.textColor = .hexString(titleColor)
        titleLabel.text = title
    }
    
    func updateUI(bgUrl: String, badgeUrl: String, titleColor: String, title: String, animated: Bool) {
        isUseOldStyle = false
        
        let duration: TimeInterval = animated ? 0.12 : 0.0
        
        bgImgView.image = nil
        if let url = URL(string: bgUrl) {
            KingfisherManager.shared.retrieveImage(with: url) { [weak self] result in
                guard case let .success(value) = result else { return }
                guard let kUrl = value.originalSource.url, kUrl == url else { return }
                Task { @MainActor [weak self] in
                    guard let self else { return }
                    self.bgImgView.image = self.resizableBgImage(value.image)
                    self.bgImgView.jp.addFade(duration: duration)
                }
            }
        }
        
        let url = URL(string: badgeUrl)
        badgeView.kf.setImage(with: url) { [weak self] result in
            guard case let .success(value) = result else { return }
            guard let kUrl = value.originalSource.url, kUrl == url else { return }
            Task { @MainActor [weak self] in
                guard let self else { return }
                self.badgeView.image = value.image
                self.badgeView.jp.addFade(duration: duration)
            }
        }
        
        titleLabel.textColor = .hexString(titleColor)
        titleLabel.text = title
        titleLabel.jp.addFade(duration: duration)
    }
    
    /// 旧版家族铭牌
    func updateUI(familyLv: Int, title: String) {
        isUseOldStyle = true
        
        bgImgView.kf.cancelDownloadTask()
        bgImgView.image = nil
        
        badgeView.kf.cancelDownloadTask()
//        badgeView.jkr_setFamilyLittleNameplatesBackgroundImage(withFamilyLv: familyLv)
        
//        titleLabel.textColor = UIColor.jkr_familynamepltesTextColor(withFamilyLv: familyLv)
        titleLabel.text = title
    }
    
    func clear() {
        clear(animated: false)
    }
    
    func clear(animated: Bool) {
        let duration: TimeInterval = animated ? 0.12 : 0.0
        
        bgImgView.kf.cancelDownloadTask()
        bgImgView.image = nil
        bgImgView.jp.addFade(duration: duration)
        
        badgeView.kf.cancelDownloadTask()
        badgeView.image = nil
        badgeView.jp.addFade(duration: duration)
        
        titleLabel.text = nil
        titleLabel.jp.addFade(duration: duration)
    }
}

#if DEBUG
// MARK: - DEBUG
extension FamilyNameplateView {
    // EMLFamilyRankingTopCell h: 20, f: 9
    // EMLFamilyRankingCell h: 20, f: 9
    // EMLHomePopularListTableViewCell h: 20, f: 9
    // HDFamilyGroupSetItemCell h: 20, f: 9
    // EMLProfileFamilyInfoView h: 20, f: 9
    // JKRChatRoomTopBar h: 20, f: 9
    // EMLChatRoomUserInfoCard h: 20.px, f: 9.px
    // JKRFamilyDetailHeaderView h: 25, f: 12
    
    func updateUI(bg: String, badge: String, title: String) {
        updateUI(bg: bg, badge: badge, title: title, animated: false)
    }
    
    func updateUI(bg: String, badge: String, title: String, animated: Bool) {
        let duration: TimeInterval = animated ? 0.12 : 0.0
        
        if let image = bg.jp.image {
            bgImgView.image = image.resizableImage(withCapInsets: UIEdgeInsets(
                top: 0,
                left: image.size.width * 0.4,
                bottom: 0,
                right: image.size.width * 0.4
            ), resizingMode: .stretch)
        } else {
            bgImgView.image = nil
        }
        bgImgView.jp.addFade(duration: duration)
        
        badgeView.image = badge.jp.image
        badgeView.jp.addFade(duration: duration)
        
        titleLabel.textColor = .randomColor
        titleLabel.text = title
        titleLabel.jp.addFade(duration: duration)
    }
}
#endif
