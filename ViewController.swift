//
//  ViewController.swift
//  sanskrit subhashit
//
//  Created by Sumedha Gogate on 6/23/17.
//  Copyright © 2017 Sumedha Gogate. All rights reserved.
//

import UIKit
import AVFoundation
 var start = true
var insidelist = [String]()
var localsound = ""
var parameter = ""
extension String {
    func beginsWith (str: String) -> Bool {
        if let range = self.range(of: str) {
            return range.lowerBound == self.startIndex
        }
        return false
    }
}
class ViewController: UIViewController {

    
 
    @IBAction func share(_ sender: Any) {
        let vc = UIActivityViewController(activityItems: ["सुभाषित:",self.subhashit.text,"मराठी अर्थ:",self.Marathiarth.text,"English Meaning:",self.Englisharth.text,"From: www.sanskritdeepika.org"],applicationActivities: nil)
       vc.popoverPresentationController?.barButtonItem = sender as? UIBarButtonItem
        if (UIDevice.current.userInterfaceIdiom == UIUserInterfaceIdiom.pad)
        {
            //ios > 8.0
            if ( vc.responds(to: #selector(getter: UIViewController.popoverPresentationController)) ) {
                vc.popoverPresentationController?.sourceView = super.view
            }
        }
        self.present(vc,animated:true,completion:nil)
    
    }
    
 
    
    @IBOutlet weak var marathi: UILabel!
    @IBOutlet weak var english: UILabel!
    @IBOutlet weak var playPauseBtn: UIBarButtonItem!
    @IBOutlet weak var subhashittran: UITextView!
    @IBOutlet weak var Marathiarth: UITextView!
    @IBOutlet weak var myToolBar: UIToolbar!
    @IBOutlet weak var subhashit: UITextView!
    @IBOutlet weak var Englisharth: UITextView!
   var meaning = ""
    var arth = ""
    var translitarate = ""
    var subhashitText = ""
    var ButtonAVPlayer:AVPlayer!
    var playItem:AVPlayerItem!
  var net = true
 
    
    @IBOutlet weak var activityindicator: UIActivityIndicatorView!
    @IBAction func playpause(_ sender: UIBarButtonItem) {
   
     var barButtonItems = self.myToolBar.items!
        if ButtonAVPlayer.rate == 0
    {
    ButtonAVPlayer.play()
 
    NotificationCenter.default.addObserver(forName: .AVPlayerItemDidPlayToEndTime, object: self.ButtonAVPlayer.currentItem, queue: nil, using: { (_) in
        DispatchQueue.main.async {
            self.ButtonAVPlayer.seek(to: CMTime.zero)
            
            barButtonItems[2] = UIBarButtonItem(barButtonSystemItem: self.ButtonAVPlayer.rate == 0.0 ? .play : .pause,target: self, action: #selector(ViewController.playpause(_:)))
            self.myToolBar.setItems(barButtonItems, animated: true)

                    }
          } )
    }
        else
        {
            ButtonAVPlayer.pause()
        }
       // var barButtonItems = myToolBar.items!
        barButtonItems[2] = UIBarButtonItem(barButtonSystemItem: ButtonAVPlayer.rate == 0.0 ? .play : .pause,target: self, action: #selector(ViewController.playpause(_:)))
        myToolBar.setItems(barButtonItems, animated: true)
    }
 
    
    @IBAction func refresh(_ sender: Any) {
        
        parameter = ""
       
      var playButton =  myToolBar.items!
       playButton[2] = UIBarButtonItem(barButtonSystemItem: .play ,target: self, action: #selector(ViewController.playpause(_:)))
        myToolBar.setItems(playButton, animated: true)
        activityindicator.startAnimating()
        get()
         activityindicator.stopAnimating()
    }
   
    override func viewDidLoad() {
        super.viewDidLoad()
              
        navigationItem.leftBarButtonItem?.tintColor = UIColor.white
        navigationItem.rightBarButtonItem?.tintColor = UIColor.white
       self.view.backgroundColor = UIColor(patternImage: UIImage(named: "tan_parchment.png")!)
     
        myToolBar.tintColor = UIColor.black
        myToolBar.barTintColor = UIColor(red: 0.9, green: 0.5, blue: 0.5, alpha: 0.5)
     activityindicator.startAnimating()
        get()
     activityindicator.stopAnimating()
        
    }
  
    
    override func viewDidAppear(_ animated: Bool) {
       
        var playButton =  myToolBar.items!
        playButton[2] = UIBarButtonItem(barButtonSystemItem: .play ,target: self, action: #selector(ViewController.playpause(_:)))
        myToolBar.setItems(playButton, animated: true)
   
    }
   
   
    
    override func viewDidDisappear(_ animated: Bool) {
     
        if (net == true) {ButtonAVPlayer.pause()}
    }
   
    
    func get()
       {
       
        guard let url = URL(string: "http://sanskritdeepika.org/display.php") else {
                return}
           let parameters = ["subh_small":parameter]
            var request = URLRequest(url: url)
            request.httpMethod = "POST"
        //print (parameters)
            request.addValue("application/json", forHTTPHeaderField: "Content-type")
            guard let httpbody = try? JSONSerialization.data(withJSONObject: parameters, options: []) else {return}
            request.httpBody = httpbody
                  let task = URLSession.shared.dataTask(with: request, completionHandler: {(data,response,error) in
                if response == nil
                {  self.net = false
                     DispatchQueue.main.async(execute: {
                    let alert = UIAlertController(title: " Try Again..", message: "Connection error", preferredStyle: .alert)
                        
                        
                        alert.addAction(UIAlertAction(title: "Close", style: .cancel, handler: nil))
                        self.present(alert, animated: true)
                        
                    })
                       return
                  
                } else { self.net = true
                if let content = data
                { //print(content)
                    do
                    {
                        let dict = try JSONSerialization.jsonObject(with: content, options: JSONSerialization.ReadingOptions.mutableContainers) as AnyObject
                   DispatchQueue.main.async(execute: {
                        if let smar = dict["mar"]
                        {
                            self.arth = smar as! String
                            self.Marathiarth.text = smar as? String
                        
                        }
                        else
                        {print("mar--error here")
                        }
                        if let smar = dict["translation"]
                        {
                            self.meaning = smar as! String
                           self.Englisharth.text = smar as? String
                        
                        }
                        else
                       {print("mar--error here")
                       }

                        if let smar = dict["subh"]
                        {
                            self.subhashit.text = smar as? String
                            self.subhashitText = smar as! String
                        
                        }
                        else
                        {print("subh---error here")
                        }
                       if let smar = dict["etran"]
                        {
                            self.subhashittran.text = smar as? String
                           self.translitarate = smar as! String
                            
                          
                        
                        }
                        else
                        {print("subh---error here")
                        }
                      })
                        if let smar = dict["mp3path"]
                        {   localsound = (smar as? String)!
                            let audiostring = "http://sanskritdeepika.org/images/newsound/sound/subhashit/"+localsound+".mp3"
                            let urlx = URL(string: audiostring)
                            self.playItem = AVPlayerItem(url: urlx!)
                            
                            self.ButtonAVPlayer = AVPlayer(playerItem: self.playItem)
                            
                        }
                        else
                        {print("mp3---error here")
                        }
 
 
 
                        
                    }catch
                    { print("----error------",error)
                    }
                }
                    }
            })
                task.resume()
        
  if (start == true)
  { let mylisturl = URL(string: "http://sanskritdeepika.org/displaysubh_small.php")
    
         let task1 =  URLSession.shared.dataTask(with: mylisturl!, completionHandler: { (data1, response1, error1)->Void in
   
         if let json1 = try? JSONSerialization.jsonObject(with: data1!, options: .allowFragments) as? NSDictionary
          {
             if let res = json1!.value(forKey: "res") as? NSArray {
                for result in res{
                                  if let resdict = result as? NSDictionary
                                   {  if let name = resdict.value(forKey: "subh_small")
                                     {
                                     insidelist.append(name as! String)
                                     }
    
                                   }
                                }
    
                  }
         }
      })
    task1.resume()
    start = false
    
    }
 }
    
}




