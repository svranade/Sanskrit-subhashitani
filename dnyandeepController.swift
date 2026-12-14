//
//  dnyandeepcontroller.swift
//  subhashitani
//
//  Created by Sumedha Gogate on 7/6/17.
//  Copyright © 2017 Sumedha Gogate. All rights reserved.
//

import UIKit
import WebKit
class dnyandeepController: UIViewController ,UIScrollViewDelegate   {
   
   // @IBOutlet weak var lekh: UIWebView!
   
    @IBAction func dnyandeep(_ sender: Any) {
        
        UIApplication.shared.openURL(URL(string: "http://mysangli.com/derf.html")!)

        
    }
    override func viewDidLoad() {
        
       
     //   self.lekh.scrollView.delegate = self
     ////   self.lekh.scrollView.minimumZoomScale = 0.8
      //  self.lekh.scrollView.maximumZoomScale = 10.0
        
        //self.lekh.scrollView.zoomScale = 1.0
        
       //UIApplication.shared.openURL(URL(string: "http://mysangli.com.com")!)
          // let URL1 = URL(string: "http://mysangli.com/derf.html")
        
            
       // lekh.loadRequest(URLRequest(url: URL1!))
        
        
    
    
    }
    
    
    
}
