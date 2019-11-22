//
//  PageFourViewController.swift
//  Ghosts of Key West
//
//  Created by Diane Rothrock on 7/3/19.
//  Copyright © 2019 Rothrock Group, LLC. All rights reserved.
//

import UIKit
import AVFoundation

class PageFourViewController: UIViewController {
    @IBOutlet weak var play: UIButton!
    @IBOutlet weak var pause: UIButton!
    @IBOutlet weak var slider: UISlider!
    
    var audioPlayer: AVAudioPlayer!
    var timer = Timer ()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        do {
            let audioSession = AVAudioSession.sharedInstance()
            try audioSession.setCategory(AVAudioSession.Category.playback)
            try audioSession.setActive(true)
            audioPlayer = try AVAudioPlayer(contentsOf: URL.init(fileURLWithPath: Bundle.main.path(forResource: "audio4", ofType: "mp3")!))
            audioPlayer.prepareToPlay()
        }
        catch {
            print(error)
        }
        slider.maximumValue = Float(audioPlayer.duration)
        
        timer = Timer.scheduledTimer(timeInterval: 0.5, target: self, selector: #selector(self.updateSlider), userInfo: nil, repeats: true)
        // Do any additional setup after loading the view.
    }
    
    @IBAction func play(_ sender: Any) {
        audioPlayer.play()
    }
    
    @IBAction func pause(_ sender: Any) {
        audioPlayer.pause()
    }
    
    @IBAction func slider(_ sender: Any) {
        audioPlayer.stop()
        audioPlayer.currentTime = TimeInterval(slider.value)
        audioPlayer.prepareToPlay()
        audioPlayer.play()
    }
    
    @objc func updateSlider(){
        slider.value = Float(audioPlayer.currentTime)
        
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        if timer == timer {
            timer.invalidate()
            
        }
    }

    
}
