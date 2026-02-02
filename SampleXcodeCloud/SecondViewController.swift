//
//  SecondViewController.swift
//  SampleXcodeCloud
//
//  Created by 高浜一道 on 2026/02/02.
//

import UIKit

class SecondViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "自然遺産"

        let textView = UITextView()
        textView.isEditable = false
        textView.font = UIFont.systemFont(ofSize: 12)
        textView.text = """
        🌿 日本の自然遺産（5件）

        1. 屋久島（鹿児島県）1993年
        2. 白神山地（青森県・秋田県）1993年
        3. 知床（北海道）2005年
        4. 小笠原諸島（東京都）2011年
        5. 奄美大島、徳之島、沖縄島北部及び西表島（鹿児島県・沖縄県）2021年
        """

        textView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(textView)
        NSLayoutConstraint.activate([
            textView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            textView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor),
            textView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor),
            textView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
    }
}
