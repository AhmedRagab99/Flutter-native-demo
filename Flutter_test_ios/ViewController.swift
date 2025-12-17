//
//  ViewController.swift
//  Flutter_test_ios
//
//  Created by Ahmed Ragab on 16/12/2025.
//

import UIKit
import Flutter

class ViewController: UIViewController {
    private var flutterEngine: FlutterEngine? = nil
    private var methodChannel: FlutterMethodChannel? = nil
    private var sharedName: String = "- test "
    private var sharedValue: Int = -200
    
    private let nameLabel = UILabel()
    private let valueLabel = UILabel()
    private let showFlutterButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupFlutter()
    }

    private func setupUI() {
        view.backgroundColor = .white
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        valueLabel.translatesAutoresizingMaskIntoConstraints = false
        showFlutterButton.translatesAutoresizingMaskIntoConstraints = false
        nameLabel.text = "Name: \(sharedName)"
        valueLabel.text = "Value: \(sharedValue)"
        showFlutterButton.setTitle("Show Flutter Screen", for: .normal)
        showFlutterButton.addTarget(self, action: #selector(showFlutter), for: .touchUpInside)
        view.addSubview(nameLabel)
        view.addSubview(valueLabel)
        view.addSubview(showFlutterButton)
        NSLayoutConstraint.activate([
            nameLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            nameLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 80),
            valueLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            valueLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 20),
            showFlutterButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            showFlutterButton.topAnchor.constraint(equalTo: valueLabel.bottomAnchor, constant: 40)
        ])
    }

    private func setupFlutter() {
        let engine = FlutterEngine(name: "my flutter engine")
        engine.run()
        self.flutterEngine = engine
        let channel = FlutterMethodChannel(name: "com.example.flutter_module_templates/native", binaryMessenger: engine.binaryMessenger)
        self.methodChannel = channel
        channel.invokeMethod("receiveObject", arguments: ["name": self.sharedName, "value": self.sharedValue])
        // Listen for data from Flutter
        channel.setMethodCallHandler { [weak self] call, result in
            guard let self = self else { return }
            if call.method == "sendObject" || call.method == "updateFromNative" {
                if let args = call.arguments as? [String: Any],
                   let name = args["name"] as? String,
                   let value = args["value"] as? Int {
                    self.sharedName = name
                    self.sharedValue = value
                    DispatchQueue.main.async {
                        self.nameLabel.text = "Name: \(name)"
                        self.valueLabel.text = "Value: \(value)"
                    }
                    result(["name": name, "value": value])
                    navigationController?.pushViewController(DataDetailViewController(name: name, value: value, methodChannel: methodChannel!), animated: true)
                    return
                }
            } else if call.method == "receiveObject" {
                // Return current shared data
                result(["name": self.sharedName, "value": self.sharedValue])
                
                return
            }
            result(FlutterMethodNotImplemented)
        }
    }

    @objc private func showFlutter() {
        guard let engine = flutterEngine else { return }
        let flutterVC = FlutterViewController(engine: engine, nibName: nil, bundle: nil)
        navigationController?.pushViewController(flutterVC, animated: true)
        
    }
}

class DataDetailViewController: UIViewController {
    private let name: String
    private let value: Int
    private let methodChannel: FlutterMethodChannel
    private let nameLabel = UILabel()
    private let valueLabel = UILabel()
    private let updateButton = UIButton(type: .system)
    
    init(name: String, value: Int, methodChannel: FlutterMethodChannel) {
        self.name = name
        self.value = value
        self.methodChannel = methodChannel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemGroupedBackground
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        valueLabel.translatesAutoresizingMaskIntoConstraints = false
        updateButton.translatesAutoresizingMaskIntoConstraints = false
        nameLabel.text = "Detail Name: \(name)"
        valueLabel.text = "Detail Value: \(value)"
        updateButton.setTitle("Update Flutter & Pop", for: .normal)
        updateButton.addTarget(self, action: #selector(updateFlutterAndPop), for: .touchUpInside)
        view.addSubview(nameLabel)
        view.addSubview(valueLabel)
        view.addSubview(updateButton)
        NSLayoutConstraint.activate([
            nameLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            nameLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 80),
            valueLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            valueLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 20),
            updateButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            updateButton.topAnchor.constraint(equalTo: valueLabel.bottomAnchor, constant: 40)
        ])
    }
    
    @objc private func updateFlutterAndPop() {
        let updatedName = name + " (updated)"
        let updatedValue = value + 1
        let data: [String: Any] = ["name": updatedName, "value": updatedValue]
        methodChannel.invokeMethod("sendObject", arguments: data) { [weak self] _ in
            DispatchQueue.main.async {
                self?.navigationController?.popViewController(animated: true)
            }
        }
    }
}
