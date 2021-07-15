//
//  PageFourViewController.swift
//  Ghosts of Key West
//
//  Created by Diane Rothrock on 7/3/19.
//  Copyright © 2019 Rothrock Group, LLC. All rights reserved.
//

import UIKit
import AVFoundation
import StoreKit

class PageFourViewController: UIViewController {
    @IBOutlet weak var current_time: UILabel!
    @IBOutlet weak var dur: UILabel!
    @IBOutlet weak var slider: UISlider!
    @IBOutlet weak var play: UIButton!
    
    
    var audioPlayer: AVAudioPlayer!
    var timer = Timer ()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if #available( iOS 10.3,*){
            SKStoreReviewController.requestReview()
        }
        
        do {
            let audioSession = AVAudioSession.sharedInstance()
            try audioSession.setCategory(AVAudioSession.Category.playback)
            try audioSession.setActive(true)
            audioPlayer = try AVAudioPlayer(contentsOf: URL.init(fileURLWithPath: Bundle.main.path(forResource: "audio6", ofType: "mp3")!))
            audioPlayer.prepareToPlay()
        }
        catch {
            print(error)
        }
        slider.maximumValue = Float(audioPlayer.duration)
        
        timer = Timer.scheduledTimer(timeInterval: 0.25, target: self, selector: #selector(self.updateSlider), userInfo: nil, repeats: true)
        // Do any additional setup after loading the view.
    }
    
    @IBAction func play(_ sender: Any) {
        if audioPlayer.isPlaying {
            audioPlayer.pause()
            play.setImage(UIImage(named: "play.png"), for: .normal)
        }
        else {
            audioPlayer.play()
            play.setImage(UIImage(named: "pause.png"), for: .normal)
        }
    }
    
    @IBAction func slider(_ sender: Any) {
        audioPlayer.stop()
        audioPlayer.currentTime = TimeInterval(slider.value)
        audioPlayer.prepareToPlay()
        audioPlayer.play()
        play.setImage(UIImage(named: "pause.png"), for: .normal)
    }
    
    @objc func updateSlider(){
        slider.value = Float(audioPlayer.currentTime)
        self.updateCurrentTime()
        self.updateDuration()
    }
    
    func updateCurrentTime() {
        let currentTime1 = Int((audioPlayer?.currentTime)!)
        let minutes = currentTime1/60
        let seconds = currentTime1 - minutes * 60
        current_time.text = NSString(format: "%01d:%02d", minutes,seconds) as String
    }
    
    func updateDuration() {
        let dur1 = Int((audioPlayer!.duration - (audioPlayer!.currentTime)))
        let minutes2 = dur1/60
        let seconds2 = dur1 - minutes2 * 60
        dur.text = NSString(format: "%01d:%02d", minutes2,seconds2) as String
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        if timer == timer {
            timer.invalidate()
        }
    }
    
}
