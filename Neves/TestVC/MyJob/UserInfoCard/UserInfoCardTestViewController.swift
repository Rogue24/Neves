//
//  UserInfoCardTestViewController.swift
//  Neves
//
//  Created by aa on 2026/9/17.
//

import UIKit
import FunnyButton

class UserInfoCardTestViewController: TestBaseViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(false, animated: animated)
        navigationController?.interactivePopGestureRecognizer?.delegate = nil
        if #available(iOS 26.0, *) {
            navigationController?.interactiveContentPopGestureRecognizer?.delegate = nil
        }
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        removeFunnyActions()
        addFunnyAction(name: "100875") { [weak self] in
            guard let self else { return }
            let card = EMLChatRoomUserInfoCard(uid: 100875, isMystery: false)
            EMLPopView.show(card: card, bgColor: .rgb(0, 0, 0, a: 0.2), on: self.view)
        }
        addFunnyAction(name: "101610") { [weak self] in
            guard let self else { return }
            let card = EMLChatRoomUserInfoCard(uid: 101610, isMystery: false)
            EMLPopView.show(card: card, bgColor: .rgb(0, 0, 0, a: 0.2), on: self.view)
        }
        addFunnyAction(name: "102129") { [weak self] in
            guard let self else { return }
            let card = EMLChatRoomUserInfoCard(uid: 102129, isMystery: false)
            EMLPopView.show(card: card, bgColor: .rgb(0, 0, 0, a: 0.2), on: self.view)
        }
        addFunnyAction(name: "103360") { [weak self] in
            guard let self else { return }
            let card = EMLChatRoomUserInfoCard(uid: 103360, isMystery: false)
            EMLPopView.show(card: card, bgColor: .rgb(0, 0, 0, a: 0.2), on: self.view)
        }
        addFunnyAction(name: "106230") { [weak self] in
            guard let self else { return }
            let card = EMLChatRoomUserInfoCard(uid: 106230, isMystery: false)
            EMLPopView.show(card: card, bgColor: .rgb(0, 0, 0, a: 0.2), on: self.view)
        }
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        removeFunnyActions()
        JPHUD.dismiss()
    }
}

