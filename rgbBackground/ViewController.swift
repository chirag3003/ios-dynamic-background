//
//  ViewController.swift
//  rgbBackground
//
//  Created by SDC-USER on 04/08/25.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var blueSlider: UISlider!
    @IBOutlet weak var greenSlider: UISlider!
    @IBOutlet weak var redSlider: UISlider!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        view.backgroundColor=UIColor(red: CGFloat(redSlider.value), green: CGFloat(greenSlider.value), blue: CGFloat(blueSlider.value), alpha: 1.0)
    }

    @IBAction func onSliderChange(_ sender: UISlider, forEvent event: UIEvent) {
        let red = redSlider.value
        let green = greenSlider.value
        let blue = blueSlider.value
        print(red, green, blue, CGFloat(red), CGFloat(green), CGFloat(blue), separator: " ")
        
        view.backgroundColor = UIColor(red: CGFloat(red), green: CGFloat(green), blue: CGFloat(blue), alpha: 1.0)
    }
    
    @IBAction func onRedToggle(_ sender: UISwitch) {
        if(sender.isOn){
            redSlider.isEnabled = true
        } else {
            redSlider.isEnabled = false
            redSlider.value = 0
        }
        view.backgroundColor = UIColor(red: CGFloat(redSlider.value), green: CGFloat(greenSlider.value),blue: CGFloat(blueSlider.value), alpha: 1.0)
        
    }
    @IBAction func onGreenToggle(_ sender: UISwitch) {
        if(sender.isOn){
            greenSlider.isEnabled = true
        } else {
            greenSlider.isEnabled = false
            greenSlider.value = 0
        }
        view.backgroundColor = UIColor(red: CGFloat(redSlider.value), green: CGFloat(greenSlider.value),blue: CGFloat(blueSlider.value), alpha: 1.0)
    }
    @IBAction func onBlueToggle(_ sender: UISwitch) {
        if sender.isOn {
            blueSlider.isEnabled = true
        } else {
            blueSlider.isEnabled = false
            blueSlider.value = 0
        }
        view.backgroundColor = UIColor(red: CGFloat(redSlider.value), green: CGFloat(greenSlider.value),blue: CGFloat(blueSlider.value), alpha: 1.0)
    }
}

