//
//  catagories.swift
//  subhashitani
//
//  Created by Sumedha Gogate on 6/29/17.
//  Copyright © 2017 Sumedha Gogate. All rights reserved.
//

import UIKit
 


class catagories:  UIViewController,UITableViewDataSource,UITableViewDelegate,UISearchBarDelegate{
   
   @IBOutlet weak var searchBar: UISearchBar!
   
    @IBOutlet weak var tView: UITableView!
    
    var filterData = [String]()
    
    var isSearching = false
    
    override var prefersStatusBarHidden: Bool {
        return true
    }
    func colorForIndex(index: Int) -> UIColor {
        let itemCount = insidelist.count - 1
        let val = (CGFloat(index) / CGFloat(itemCount)) //* 10
       
        return UIColor(red: 0.9, green: 0.5, blue: 0.5-val, alpha: 0.5)
    }
    
    override func viewDidLoad() {
            //  super.viewDidLoad()
       
     
             
   self.tView.tableFooterView = UIView()
    }
    
    
   
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
      
        if isSearching == true {
           return filterData.count
        }
      else
        {return insidelist.count}
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
      
        let listitem1 = tableView.dequeueReusableCell(withIdentifier: "ListItem",for: indexPath)
        let  mylabel = listitem1.viewWithTag(100) as! UILabel
        listitem1.backgroundColor = colorForIndex(index: indexPath.row)
                if isSearching == true
        {   mylabel.text = filterData[indexPath.row]
        } else
        {
        mylabel.text = insidelist[indexPath.row]
          
        }
        return listitem1
    }
    
    
   /*override func viewDidAppear(_ animated: Bool)
    {
       super.viewDidAppear(animated)
        //navigationController?.setNavigationBarHidden (false, animated:false)
        //reload the table view to check for new contacts
        self.tableView.reloadData()
    }*/

    
   func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath)
   {
    if isSearching == false {
     parameter = insidelist[indexPath.row]
              // print (parameter)
        
    }else
    {parameter = filterData[indexPath.row]}
    
        performSegue(withIdentifier: "subhashitdetail", sender: self)

    }
    
    func searchBarTextDidBeginEditing(_ searchBar: UISearchBar) {
    searchBar.setShowsCancelButton(true, animated: true)
       }
    
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        searchBar.text = nil
        
        searchBar.setShowsCancelButton(false, animated: true)
        
        // Remove focus from the search bar.
        searchBar.endEditing(true)
        if searchBar.text == nil || searchBar.text == "" {self.tView.reloadData()
            
        }
    }
    
      func searchBar(_ searchBar: UISearchBar, textDidChange searchtext: String )
    {
       
        if searchBar.text == nil || searchBar.text == "" {
            isSearching = false
            view.endEditing(true)
           
        }
        else
        {
           isSearching = true
           
            filterData = insidelist.filter{ (text1:String) -> Bool in
                if text1.beginsWith(str: self.searchBar.text!) == true {return true}
            
                else {return false}
            }
        
        
        }
      
    self.tView.reloadData()
    }
    
}
