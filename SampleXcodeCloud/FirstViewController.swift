//
//  FirstViewController.swift
//  SampleXcodeCloud
//
//  Created by 高浜一道 on 2026/02/02.
//

import UIKit

class FirstViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "文化遺産"

        let textView = UITextView()
        textView.isEditable = false
        textView.font = UIFont.systemFont(ofSize: 12)
        textView.text = """
        🏯 日本の文化遺産（21件）

        1. 法隆寺地域の仏教建造物（奈良県）1993年
        2. 姫路城（兵庫県）1993年
        3. 古都京都の文化財（京都府・滋賀県）1994年
        4. 白川郷・五箇山の合掌造り集落（岐阜県・富山県）1995年
        5. 原爆ドーム（広島県）1996年
        6. 厳島神社（広島県）1996年
        7. 古都奈良の文化財（奈良県）1998年
        8. 日光の社寺（栃木県）1999年
        9. 琉球王国のグスク及び関連遺産群（沖縄県）2000年
        10. 紀伊山地の霊場と参詣道（三重県・奈良県・和歌山県）2004年
        11. 石見銀山遺跡とその文化的景観（島根県）2007年
        12. 平泉―仏国土（浄土）を表す建築・庭園及び考古学的遺跡群（岩手県）2011年
        13. 富士山―信仰の対象と芸術の源泉（山梨県・静岡県）2013年
        14. 富岡製糸場と絹産業遺産群（群馬県）2014年
        15. 明治日本の産業革命遺産 製鉄・製鋼、造船、石炭産業（8県）2015年
        16. ル・コルビュジエの建築作品―近代建築運動への顕著な貢献（東京都）2016年
        17.「神宿る島」宗像・沖ノ島と関連遺産群（福岡県）2017年
        18. 長崎と天草地方の潜伏キリシタン関連遺産（長崎県・熊本県）2018年
        19. 百舌鳥・古市古墳群（大阪府）2019年
        20. 北海道・北東北の縄文遺跡群（北海道・青森県・岩手県・秋田県）2021年
        21. 佐渡島の金山（新潟県）2024年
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
