//
//  ViewController.swift
//  QuickReview
//
//  Created by Amit Maruti Atale on 02/05/26.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .white
        title = "Home"

        // ❌ Crash example (keep for AI testing)
        let arr = [1, 2, 3]
      //  print(arr[10])  // crash

        // ❌ Duplicate logic
        var a = 220
        if a > 20 {
            print("a is bigger")
        }

        if a > 20 {
            print("a is bigger")
        }

        setupButton()
    }

    func setupButton() {
        let button = UIButton(type: .system)
        button.setTitle("Open List", for: .normal)
        button.frame = CGRect(x: 100, y: 200, width: 150, height: 50)

        button.addTarget(self, action: #selector(openList), for: .touchUpInside)

        view.addSubview(button)
    }

    @objc func openList() {
        let vc = ListViewController()
        navigationController?.pushViewController(vc, animated: true)
    }
}
