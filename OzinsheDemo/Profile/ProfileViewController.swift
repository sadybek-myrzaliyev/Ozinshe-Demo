//
//  ProfileViewController.swift
//  OzinsheDemo
//
//  Created by Садыбек Мырзалиев on 29.11.2026.
//

import UIKit
import SnapKit

class ProfileViewController: UIViewController {
    
    lazy var profileImage = {
        let image = UIImageView()
        image.image = UIImage(named: "Image (1)")
        image.clipsToBounds = true
        image.contentMode = .scaleAspectFit
        
        
        return image
    }()
    
    lazy var titleLabel = {
        let label = UILabel()
        label.text = "Менің профилім"
        label.font = UIFont(name:"SFProDisplay-Bold", size: 24)
        label.textColor = UIColor(named: "#111827")
        
        return label
    }()
    
    lazy var emailLabel = {
        let label = UILabel()
        label.text = "ali@gmail.com"
        label.font = UIFont(name:"SFProDisplay-Bold", size: 14)
        label.textColor = UIColor(named: "9CA3AF")
        
        return label
    }()
    
    //    MARK: View пользователя
    
    lazy var profileView = {
        let view = UIView()
        view.backgroundColor = UIColor(named: "ProfileImageBackground")
        
        //        MARK: 1 кнопка
        
        let personalDataButton = UIButton()
        personalDataButton.setTitleColor(UIColor(named: "ButtonColor"), for: .normal)
        personalDataButton.setTitle("Жеке деректер", for: .normal)
        personalDataButton.titleLabel?.font = UIFont(name: "SF-Pro-Display-Regular", size: 16)
        
        let miniLabel = UILabel()
        miniLabel.text = "Өңдеу"
        miniLabel.textColor = UIColor(named: "miniLabelColor")
        miniLabel.font = UIFont(name: "SF Pro Display", size: 12)
        
        let arrowImage = UIImageView()
        arrowImage.image = UIImage(named: "Chevron-Right-Outlinearrow")
        arrowImage.contentMode = .scaleAspectFit
        
        let bottomViewOfPersonalData = UIView()
        bottomViewOfPersonalData.backgroundColor = UIColor(named: "#D1D5DB")
        
        //        MARK: 2 кнопка
        
        let changePasswordButton = UIButton()
        changePasswordButton.setTitleColor(UIColor(named: "ButtonColor"), for: .normal)
        changePasswordButton.setTitle("Құпия сөзді өзгерту", for: .normal)
        changePasswordButton.titleLabel?.font = UIFont(name: "SF Pro Display", size: 16)
        
        let arrowImage2 = UIImageView()
        arrowImage2.image = UIImage(named: "Chevron-Right-Outlinearrow")
        arrowImage2.contentMode = .scaleAspectFit
        
        let bottomViewOfChangePassword = UIView()
        bottomViewOfChangePassword.backgroundColor = UIColor(named: "#D1D5DB")
        
        //      MARK: 3 кнопка
        
        let languageSelectionButton = UIButton()
        languageSelectionButton.setTitleColor(UIColor(named: "ButtonColor"), for: .normal)
        languageSelectionButton.setTitle("Тіл", for: .normal)
        languageSelectionButton.titleLabel?.font = UIFont(name: "SF Pro Display", size: 16)
        
        let miniLabel2 = UILabel()
        miniLabel2.text = "Қазақша"
        miniLabel2.textColor = UIColor(named: "miniLabelColor")
        miniLabel2.font = UIFont(name: "SF Pro Display", size: 12)
        
        let arrowImage3 = UIImageView()
        arrowImage3.image = UIImage(named: "Chevron-Right-Outlinearrow")
        arrowImage3.contentMode = .scaleAspectFit
        
        let bottomViewOfLanguageSelection = UIView()
        bottomViewOfLanguageSelection.backgroundColor = UIColor(named: "#D1D5DB")
        
        //        MARK: 4 кнопка
        
        let themeSelectionButton = UIButton()
        themeSelectionButton.setTitleColor(UIColor(named: "ButtonColor"), for: .normal)
        themeSelectionButton.setTitle("Қараңғы режим", for: .normal)
        themeSelectionButton.titleLabel?.font = UIFont(name: "SF Pro Display", size: 16)
        
        let switchButton = UISwitch()
        switchButton.isOn = false
        switchButton.onTintColor = UIColor(named: "PurpleColor")
        switchButton.thumbTintColor = .white
        
                
        view.addSubview(personalDataButton)
        view.addSubview(miniLabel)
        view.addSubview(bottomViewOfPersonalData)
        view.addSubview(arrowImage)
        
        view.addSubview(changePasswordButton)
        view.addSubview(arrowImage2)
        view.addSubview(bottomViewOfChangePassword)
        
        view.addSubview(languageSelectionButton)
        view.addSubview(miniLabel2)
        view.addSubview(arrowImage3)
        view.addSubview(bottomViewOfLanguageSelection)
        
        view.addSubview(themeSelectionButton)
        view.addSubview(switchButton)
        
        
        
        
        personalDataButton.snp.makeConstraints { make in
            make.left.equalToSuperview().offset(24)
            make.height.equalTo(64)
            
        }
        
        miniLabel.snp.makeConstraints { make in
            
            make.centerY.equalTo(personalDataButton.snp.centerY)
            make.right.equalTo(arrowImage.snp.left).offset(-8)

        }
        
        
        bottomViewOfPersonalData.snp.makeConstraints { make in
            
            make.height.equalTo(1)
            make.horizontalEdges.equalToSuperview().inset(24)
            make.bottom.equalTo(personalDataButton.snp.bottom)
        }
        
        arrowImage.snp.makeConstraints { make in
            
            make.size.equalTo(16)
            make.centerY.equalTo(personalDataButton)
            make.right.equalToSuperview().inset(24)
            
            
        }
        
        changePasswordButton.snp.makeConstraints { make in
            
            make.top.equalTo(bottomViewOfPersonalData.snp.bottom)
            make.left.equalToSuperview().offset(24)
            make.height.equalTo(64)
            
        }
        
        arrowImage2.snp.makeConstraints { make in
            
            make.right.equalToSuperview().offset(-24)
            make.size.equalTo(16)
            make.centerY.equalTo(changePasswordButton.snp.centerY)
            
        }
        
        bottomViewOfChangePassword.snp.makeConstraints { make in
            make.height.equalTo(1)
            make.horizontalEdges.equalToSuperview().inset(24)
            make.bottom.equalTo(changePasswordButton)
        }
        
        languageSelectionButton.snp.makeConstraints { make in
            
            make.top.equalTo(bottomViewOfChangePassword.snp.bottom)
            make.left.equalToSuperview().offset(24)
            make.height.equalTo(64)
        }
        
        miniLabel2.snp.makeConstraints { make in
            make.centerY.equalTo(languageSelectionButton.snp.centerY)
            make.right.equalTo(arrowImage3.snp.left).offset(-8)
            
        }
        
        arrowImage3.snp.makeConstraints { make in
            
            make.size.equalTo(16)
            make.right.equalToSuperview().inset(24)
            make.centerY.equalTo(languageSelectionButton.snp.centerY)
            
        }
        
        bottomViewOfLanguageSelection.snp.makeConstraints { make in
            make.bottom.equalTo(languageSelectionButton)
            make.height.equalTo(1)
            make.horizontalEdges.equalToSuperview().inset(24)
            
        }
        
        themeSelectionButton.snp.makeConstraints { make in
            make.top.equalTo(bottomViewOfLanguageSelection.snp.bottom)
            make.left.equalToSuperview().inset(24)
            make.height.equalTo(64)
        }
        
            switchButton.snp.makeConstraints { make in
            make.right.equalToSuperview().inset(24)
            make.centerY.equalTo(themeSelectionButton.snp.centerY)
        }
        
        return view
    }()
    
    
    
    override func viewDidLoad() {
        
        super.viewDidLoad()
        
        view.addSubview(profileImage)
        view.addSubview(titleLabel)
        view.addSubview(emailLabel)
        view.addSubview(profileView)

        view.backgroundColor = .white
        
        setupConstraintsUI()
        setupNavController()
        
        
        
    }
    
    func setupNavController() {
        
        navigationItem.title = "Профиль"
        
        let navBarAppearance = UINavigationBarAppearance()
        navBarAppearance.configureWithOpaqueBackground()
        navBarAppearance.backgroundColor = .white
        navBarAppearance.shadowColor = .gray
        
        navigationController?.navigationBar.scrollEdgeAppearance = navBarAppearance
        navigationController?.navigationBar.standardAppearance = navBarAppearance
        
    }
    
    
    func setupConstraintsUI() {
        
        profileImage.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top).offset(24)
            make.centerX.equalToSuperview()
            make.size.equalTo(120)
            
        }
        
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(profileImage.snp.bottom).offset(24)
            make.centerX.equalToSuperview()
            
        }
        
        emailLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(8)
            make.centerX.equalToSuperview()
        }
        
        profileView.snp.makeConstraints { make in
            make.bottom.equalToSuperview()
            make.top.equalTo(emailLabel.snp.bottom).offset(24)
            make.left.equalToSuperview().offset(0)
            make.right.equalToSuperview().offset(0)
        }

    }
    
}
