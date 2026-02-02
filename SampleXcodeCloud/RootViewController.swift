//
//  RootViewController.swift
//  SampleXcodeCloud
//
//  Created by 高浜一道 on 2026/02/02.
//

import UIKit

class RootViewController: UITableViewController {

    let items = ["画面1へ", "画面2へ"]

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Root View Controller"
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
    }

    // MARK: - Table view data source

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return items.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
        cell.textLabel?.text = items[indexPath.row]
        cell.accessoryType = .disclosureIndicator
        return cell
    }

    // MARK: - Table view delegate

    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        switch indexPath.row {
        case 0:
            let vc = storyboard.instantiateViewController(withIdentifier: "FirstViewController")
            navigationController?.pushViewController(vc, animated: true)
        case 1:
            let vc = storyboard.instantiateViewController(withIdentifier: "SecondViewController")
            navigationController?.pushViewController(vc, animated: true)
        default:
            break
        }
    }
}
