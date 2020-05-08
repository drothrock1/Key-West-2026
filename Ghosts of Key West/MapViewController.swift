//
//  MapViewController.swift
//  Ghosts of Key West
//
//  Created by Diane Rothrock on 7/1/19.
//  Copyright © 2019 Rothrock Group, LLC. All rights reserved.
//

import UIKit
import MapKit
import CoreLocation

class customPin: NSObject, MKAnnotation {
    var coordinate: CLLocationCoordinate2D
    var title: String?
    var subtitle: String?
    
    init(pinTitle:String, pinSubTitle:String, location:CLLocationCoordinate2D) {
        self.title = pinTitle
        self.subtitle = pinSubTitle
        self.coordinate = location
    }
}

class MapViewController: UIViewController, CLLocationManagerDelegate, MKMapViewDelegate {

    @IBOutlet weak var map: MKMapView!
    
    let manager = CLLocationManager()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view, typically from a nib.
        let locationCenter = CLLocationCoordinate2DMake(24.5568, -81.8018)
        let span = MKCoordinateSpan(latitudeDelta: 0.013, longitudeDelta: 0.013)
        let region = MKCoordinateRegion(center: locationCenter, span: span)
        map.setRegion(region, animated: true)
        
        manager.requestWhenInUseAuthorization()
        self.map.showsUserLocation = true
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBest
        manager.startUpdatingLocation()
        
        //Site 1
        let locationSite1 = CLLocationCoordinate2DMake(24.5559, -81.8033)
        let pin1 = customPin(pinTitle: "1. La Concha Hotel", pinSubTitle: "430 Duval Street", location: locationSite1)
        self.map.addAnnotation(pin1)
        self.map.delegate = self
        
        //Site 2
        let locationSite2 = CLLocationCoordinate2DMake(24.5567, -81.7965)
        let pin2 = customPin(pinTitle: "2. Key West Cemetery", pinSubTitle: "701 Passover Lane", location: locationSite2)
        self.map.addAnnotation(pin2)
        self.map.delegate = self
        
        //Site 3
        let locationSite3 = CLLocationCoordinate2DMake(24.5571, -81.80194)
        let pin3 = customPin(pinTitle: "3. Dean-Lopez Funeral Home", pinSubTitle: "418 Simonton Street", location: locationSite3)
        self.map.addAnnotation(pin3)
        self.map.delegate = self
        
        //Site 4
        let locationSite4 = CLLocationCoordinate2DMake(24.5575, -81.80244)
        let pin4 = customPin(pinTitle: "4. The Artist House", pinSubTitle: "534 Eaton Street", location: locationSite4)
        self.map.addAnnotation(pin4)
        self.map.delegate = self
        
        //Site 5
        let locationSite5 = CLLocationCoordinate2DMake(24.557341, -81.80277)
        let pin5 = customPin(pinTitle: "5. Key West Theater", pinSubTitle: "524 Eaton Street", location: locationSite5)
        self.map.addAnnotation(pin5)
        self.map.delegate = self
        
        //Site 6
        let locationSite6 = CLLocationCoordinate2DMake(24.5571, -81.8030)
        let pin6 = customPin(pinTitle: "6. St. Paul's Church", pinSubTitle: "401 Duval Street", location: locationSite6)
        self.map.addAnnotation(pin6)
        self.map.delegate = self
        
        //Site 7
        let locationSite7 = CLLocationCoordinate2DMake(24.5577, -81.80392)
        let pin7 = customPin(pinTitle: "7. Hard Rock Cafe", pinSubTitle: "313 Duval Street", location: locationSite7)
        self.map.addAnnotation(pin7)
        self.map.delegate = self
        
        //Site 8
        let locationSite8 = CLLocationCoordinate2DMake(24.5590, -81.805)
        let pin8 = customPin(pinTitle: "8. Sloppy Joe's", pinSubTitle: "210 Duval Street", location: locationSite8)
        self.map.addAnnotation(pin8)
        self.map.delegate = self
        
        //Site 9
        let locationSite9 = CLLocationCoordinate2DMake(24.5588, -81.8055)
        let pin9 = customPin(pinTitle: "9. Captain Tony's Saloon", pinSubTitle: "428 Greene Street", location: locationSite9)
        self.map.addAnnotation(pin9)
        self.map.delegate = self
        
    }
    // Function to update user location - still needed??
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
    }
    //Add custom pins
    func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
        var annotationView = mapView.dequeueReusableAnnotationView(withIdentifier: "AnnotationView")
        
        if annotationView == nil {
            annotationView = MKAnnotationView(annotation: annotation, reuseIdentifier: "AnnotationView")
        }
        if annotation is MKUserLocation {
            return nil
        }
        else if let title = annotation.title, title == "1. La Concha Hotel" {
            annotationView?.image = UIImage(named: "Pin1")
        }
        else if let title = annotation.title, title == "2. Key West Cemetery" {
            annotationView?.image = UIImage(named: "Pin2")
        }
        else if let title = annotation.title, title == "3. Dean-Lopez Funeral Home" {
            annotationView?.image = UIImage(named: "Pin3")
        }
        else if let title = annotation.title, title == "4. The Artist House" {
            annotationView?.image = UIImage(named: "Pin4")
        }
        else if let title = annotation.title, title == "5. Key West Theater" {
            annotationView?.image = UIImage(named: "Pin5")
        }
        else if let title = annotation.title, title == "6. St Paul's Church" {
            annotationView?.image = UIImage(named: "Pin6")
        }
        else if let title = annotation.title, title == "7. Hard Rock Cafe" {
            annotationView?.image = UIImage(named: "Pin7")
        }
        else if let title = annotation.title, title == "8. Sloppy Joe's" {
            annotationView?.image = UIImage(named: "Pin8")
        }
        else if let title = annotation.title, title == "9. Captain Tony's Saloon" {
            annotationView?.image = UIImage(named: "Pin9")
        }
        annotationView?.canShowCallout = true
        annotationView?.isUserInteractionEnabled = true
        //Add detail disclosure button to every annotation -
        let btn = UIButton(type: .detailDisclosure)
        annotationView?.rightCalloutAccessoryView = btn
        
        return annotationView
        
    }
    // Function to navigate to proper VC with callout button. Must also create segues in storyboard, and set unique identifiers there.
    var selectedAnnotation: customPin?
    
    func mapView(_ mapView: MKMapView, annotationView view: MKAnnotationView, calloutAccessoryControlTapped control: UIControl) {
        
        self.selectedAnnotation = view.annotation as? customPin
        
        if selectedAnnotation?.title == "1. La Concha Hotel" {
            self.performSegue(withIdentifier: "pushSegue1", sender: view)
        }
        else if selectedAnnotation?.title == "2. Key West Cemetery" {
            self.performSegue(withIdentifier: "pushSegue2", sender: view)
        }
        else if selectedAnnotation?.title == "3. Dean-Lopez Funeral Home" {
            self.performSegue(withIdentifier: "pushSegue3", sender: view)
        }
        else if selectedAnnotation?.title == "4. The Artist House" {
            self.performSegue(withIdentifier: "pushSegue4", sender: view)
        }
        else if selectedAnnotation?.title == "5. Key West Theater" {
            self.performSegue(withIdentifier: "pushSegue5", sender: view)
        }
        else if selectedAnnotation?.title == "6. St Paul's Church" {
            self.performSegue(withIdentifier: "pushSegue6", sender: view)
        }
        else if selectedAnnotation?.title == "7. Hard Rock Cafe" {
            self.performSegue(withIdentifier: "pushSegue7", sender: view)
        }
        else if selectedAnnotation?.title == "8. Sloppy Joe's" {
            self.performSegue(withIdentifier: "pushSegue8", sender: view)
        }
        else if selectedAnnotation?.title == "9. Captain Tony's Saloon" {
            self.performSegue(withIdentifier: "pushSegue9", sender: view)
        }
    }


}

