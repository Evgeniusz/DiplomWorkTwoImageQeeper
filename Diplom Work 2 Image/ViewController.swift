//
//  ViewController.swift
//  Diplom Work 2 Image
//
//  Created by Apple on 14.01.26.
//

import UIKit
import SnapKit
import AudioToolbox

class ViewController: UIViewController {
    
    let saver = SaveLoadManager()
    let standartOffset: CGFloat = 16
    let bigStandartoffset: CGFloat = 50
    lazy var cornerRadius = ((screenWidth - (standartOffset*5))/4)/2
    let screenWidth = UIScreen.main.bounds.width
    private var pass = ""
    var switcher = 0    // 0 - first start, 1 - second
    var counterAnimation = 0
    
    
    private let labelWelcom: UILabel = {
        let label = UILabel()
        label.text = "Welcome, Create Password".localized
        label.textColor = .white
        label.font = .systemFont(ofSize: 20)
        return label
    }()
    
    private let labelMadePassword: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 40, weight: .bold)
        label.textColor = .white
        label.text = ""
        return label
    }()
    
    private let containerViewForFirstScreen: UIView = {
        let view = UIView()
        return view
    }()
    
    private let containerViewForPassword: UIView = {
        let view = UIView()
        return view
    }()
    
    private let containerViewForButtons: UIView = {
        let view = UIView()
        return view
    }()
    
    private let viewForPassword: UIView = {
        let view = UIView()
        return view
    }()
    
    private let viewForButtonsСontainer: UIView = {
        let view = UIView()
        return view
    }()
    
    private let viewForButtons: UIView = {
        let view = UIView()
        return view
    }()
    
    private let cubicForButtons: UIView = {
        let view = UIView()
        return view
    }()
    
    
    private let dotEmptyOne: UIImageView = {
        let view = UIImageView()
        return view
    }()
    
    private let dotEmptyTwo: UIImageView = {
        let view = UIImageView()
        return view
    }()
    
    private let dotEmptyThree: UIImageView = {
        let view = UIImageView()
        return view
    }()
    
    private let dotEmptyFour: UIImageView = {
        let view = UIImageView()
        return view
    }()
    
    
    private let dotFull: UIView = {
        let view = UIView()
        return view
    }()
    
    let buttonOne: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(.one, for: .normal)
        button.tintColor = .white
        return button
    }()
    
    let buttonTwo: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(.two, for: .normal)
        button.tintColor = .white
        return button
    }()
    
    let buttonThree: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(.three, for: .normal)
        button.tintColor = .white
        return button
    }()
    
    let buttonFour: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(.four, for: .normal)
        button.tintColor = .white
        return button
    }()
    
    let buttonFive: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(.five, for: .normal)
        button.tintColor = .white
        return button
    }()
    
    let buttonSix: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(.six, for: .normal)
        button.tintColor = .white
        return button
    }()
    
    let buttonSeven: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(.seven, for: .normal)
        button.tintColor = .white
        return button
    }()
    
    let buttonEight: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(.eight, for: .normal)
        button.tintColor = .white
        return button
    }()
    
    let buttonNine: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(.nine, for: .normal)
        button.tintColor = .white
        return button
    }()
    
    let buttonZero: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(.zero, for: .normal)
        button.tintColor = .white
        return button
    }()
    
    private let buttonDelete: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(.del, for: .normal)
        button.tintColor = .white
        return button
    }()
    
    private let buttonEnter: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(.enter, for: .normal)
        button.tintColor = .white
        return button
    }()
    
    lazy var buttons = [buttonOne, buttonTwo, buttonThree, buttonFour, buttonFive, buttonSix, buttonSeven, buttonEight, buttonNine, buttonZero]

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        start()
        navigationController?.navigationBar.isHidden = true
    }

    func start() {
        view.backgroundColor = .systemBlue
        loadData()
        buildViewsFirtsPage()
        constraintsForFirstPage()
        addImages()
        actionButtonOne()
        actionButtonTwo()
        actionButtonThree()
        actionButtonFour()
        actionButtonFive()
        actionButtonSix()
        actionButtonSeven()
        actionButtonEight()
        actionButtonNine()
        actionButtonZero()
        actionButtonDelete()
        actionButtonEnter()
        checkPass(string: pass)
    }
    
    func buildViewsFirtsPage(){
        view.addSubview(containerViewForFirstScreen)
        view.addSubview(labelWelcom)
        view.addSubview(labelMadePassword)
        containerViewForFirstScreen.addSubview(containerViewForPassword)
        containerViewForFirstScreen.addSubview(containerViewForButtons)
        containerViewForPassword.addSubview(viewForPassword)
        containerViewForButtons.addSubview(viewForButtonsСontainer)
        viewForButtonsСontainer.addSubview(viewForButtons)
        viewForPassword.addSubview(dotEmptyOne)
        viewForPassword.addSubview(dotEmptyTwo)
        viewForPassword.addSubview(dotEmptyThree)
        viewForPassword.addSubview(dotEmptyFour)
        viewForButtons.addSubview(cubicForButtons)
        view.addSubview(buttonOne)
        view.addSubview(buttonTwo)
        view.addSubview(buttonThree)
        view.addSubview(buttonFour)
        view.addSubview(buttonFive)
        view.addSubview(buttonSix)
        view.addSubview(buttonSeven)
        view.addSubview(buttonEight)
        view.addSubview(buttonNine)
        view.addSubview(buttonZero)
        view.addSubview(buttonDelete)
        view.addSubview(buttonEnter)
        
    }
    
    func constraintsForFirstPage(){
        
        containerViewForFirstScreen.snp.makeConstraints { make in
            make.left.right.equalToSuperview()
            make.height.equalTo(containerViewForFirstScreen.snp.width).multipliedBy(1.5)
            make.centerY.equalToSuperview()
        }
        
        labelWelcom.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(bigStandartoffset+standartOffset)
            make.centerX.equalToSuperview()
        }
        
        labelMadePassword.snp.makeConstraints { make in
            make.top.equalTo(labelWelcom.snp.bottom).offset(bigStandartoffset)
            make.centerX.equalToSuperview()
        }
        
        containerViewForPassword.snp.makeConstraints { make in
            make.left.right.equalToSuperview()
            make.top.equalToSuperview()
            make.height.equalTo(containerViewForFirstScreen.snp.height).dividedBy(2)
        }
        
        containerViewForButtons.snp.makeConstraints { make in
            make.left.right.equalToSuperview()
            make.top.equalTo(containerViewForPassword.snp.bottom)
            make.bottom.equalToSuperview()
        }
        
        viewForPassword.snp.makeConstraints { make in
            make.left.equalToSuperview().offset(bigStandartoffset)
            make.right.equalToSuperview().inset(bigStandartoffset)
            make.height.equalTo(viewForPassword.snp.width).dividedBy(5.4)
            make.centerY.equalToSuperview()
        }
        
        dotEmptyOne.snp.makeConstraints { make in
            make.left.equalToSuperview().offset(standartOffset)
            make.top.bottom.equalToSuperview()
            make.width.equalTo(dotEmptyOne.snp.height)
        }
        
        dotEmptyTwo.snp.makeConstraints { make in
            make.left.equalTo(dotEmptyOne.snp.right).offset(standartOffset)
            make.width.height.equalTo(dotEmptyOne)
        }
        
        dotEmptyThree.snp.makeConstraints { make in
            make.left.equalTo(dotEmptyTwo.snp.right).offset(standartOffset)
            make.width.height.equalTo(dotEmptyOne)
        }
        
        dotEmptyFour.snp.makeConstraints { make in
            make.left.equalTo(dotEmptyThree.snp.right).offset(standartOffset)
            make.width.height.equalTo(dotEmptyOne)
            make.right.equalToSuperview().inset(standartOffset)
        }
        
        viewForButtonsСontainer.snp.makeConstraints { make in
            make.top.bottom.equalToSuperview()
            make.width.equalTo(viewForButtonsСontainer.snp.height)
            make.center.equalToSuperview()
        }
        
        viewForButtons.snp.makeConstraints { make in
            make.left.right.bottom.equalToSuperview()
            make.height.equalTo(containerViewForButtons.snp.width)
        }
        
        cubicForButtons.snp.makeConstraints { make in
            
            make.left.top.right.equalToSuperview()
            make.height.equalTo(viewForButtons.snp.width).dividedBy(3)
        }
        buttonOne.snp.makeConstraints { make in
            make.left.equalTo(cubicForButtons).offset(standartOffset/2)
            make.top.equalTo(cubicForButtons.snp.top).offset(standartOffset/2)
            make.bottom.equalTo(cubicForButtons.snp.bottom).inset(standartOffset/2)
            make.width.equalTo(buttonOne.snp.height)
        }
        
        buttonTwo.snp.makeConstraints { make in
            make.left.equalTo(buttonOne.snp.right).offset(standartOffset)
            make.top.equalTo(buttonOne.snp.top)
            make.height.width.equalTo(buttonOne)
        }
        
        buttonThree.snp.makeConstraints { make in
            make.left.equalTo(buttonTwo.snp.right).offset(standartOffset)
            make.top.equalTo(buttonOne.snp.top)
            make.height.width.equalTo(buttonOne)
        }
        
        buttonFour.snp.makeConstraints { make in
            make.right.equalTo(buttonOne.snp.right)
            make.top.equalTo(buttonFive)
            make.width.height.equalTo(buttonOne)
        }
        
        buttonFive.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(buttonThree.snp.bottom).offset(standartOffset)
            make.width.height.equalTo(buttonOne)
        }
        
        buttonSix.snp.makeConstraints { make in
            make.left.equalTo(buttonFive.snp.right).offset(standartOffset)
            make.top.equalTo(buttonFive.snp.top)
            make.width.height.equalTo(buttonOne)
        }
        
        buttonSeven.snp.makeConstraints { make in
            make.right.equalTo(buttonOne.snp.right)
            make.top.equalTo(buttonEight)
            make.width.height.equalTo(buttonOne)
        }
        
        buttonEight.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(buttonFive.snp.bottom).offset(standartOffset)
            make.width.height.equalTo(buttonOne)
        }
        
        buttonNine.snp.makeConstraints { make in
            make.left.equalTo(buttonEight.snp.right).offset(standartOffset)
            make.top.equalTo(buttonEight.snp.top)
            make.width.height.equalTo(buttonOne)
        }
        
        buttonZero.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(buttonEight.snp.bottom).offset(standartOffset)
            make.width.height.equalTo(buttonOne)
        }
        
        buttonDelete.snp.makeConstraints { make in
            make.left.equalTo(buttonSeven.snp.left)
            make.top.equalTo(buttonZero.snp.top)
            make.width.height.equalTo(buttonOne)
        }
        
        buttonEnter.snp.makeConstraints { make in
            make.top.equalTo(buttonZero.snp.top)
            make.left.equalTo(buttonNine.snp.left)
            make.width.height.equalTo(buttonOne)
        }
        
    }
    
    func addImages(){
        dotEmptyOne.image = .dot
        dotEmptyTwo.image = .dot
        dotEmptyThree.image = .dot
        dotEmptyFour.image = .dot
    }
    
    func action(sender: UIButton){
        switch sender {
        case buttonOne:
            AudioServicesPlaySystemSound(1104)
            pass += "1"
            labelTextForPasswordBuild()
            checkPass(string: pass)
        case buttonTwo:
            AudioServicesPlaySystemSound(1104)
            pass += "2"
            labelTextForPasswordBuild()
            checkPass(string: pass)
        case buttonThree:
            AudioServicesPlaySystemSound(1104)
            pass += "3"
            labelTextForPasswordBuild()
            checkPass(string: pass)
        case buttonFour:
            AudioServicesPlaySystemSound(1104)
            pass += "4"
            labelTextForPasswordBuild()
            checkPass(string: pass)
        case buttonFive:
            AudioServicesPlaySystemSound(1104)
            pass += "5"
            labelTextForPasswordBuild()
            checkPass(string: pass)
        case buttonSix:
            AudioServicesPlaySystemSound(1104)
            pass += "6"
            labelTextForPasswordBuild()
            checkPass(string: pass)
        case buttonSeven:
            AudioServicesPlaySystemSound(1104)
            pass += "7"
            labelTextForPasswordBuild()
            checkPass(string: pass)
        case buttonEight:
            AudioServicesPlaySystemSound(1104)
            pass += "8"
            labelTextForPasswordBuild()
            checkPass(string: pass)
        case buttonNine:
            AudioServicesPlaySystemSound(1104)
            pass += "9"
            labelTextForPasswordBuild()
            checkPass(string: pass)
        case buttonZero:
            AudioServicesPlaySystemSound(1104)
            pass += "0"
            labelTextForPasswordBuild()
            checkPass(string: pass)
        case buttonDelete:
            AudioServicesPlaySystemSound(1104)
            if pass.count != 0 {
                pass.removeLast()
            }
            labelTextForPasswordBuild()
            checkPass(string: pass)
        case buttonEnter:
            AudioServicesPlaySystemSound(1104)
            saveData()
            enterNextPage()
        default: return
        }
        
    }
    
    func labelTextForPasswordBuild() {
        if switcher == 0 {
            labelMadePassword.text = pass
        } else {
            labelMadePassword.isHidden = true
        }
    }
    
    func actionButtonOne(){
        let action = UIAction {_ in
            self.action(sender: self.buttonOne)
        }
        buttonOne.addAction(action, for: .touchUpInside)
    }
    
    func actionButtonTwo(){
        let action = UIAction {_ in
            self.action(sender: self.buttonTwo)
        }
        buttonTwo.addAction(action, for: .touchUpInside)
    }
    
    func actionButtonThree(){
        let action = UIAction {_ in
            self.action(sender: self.buttonThree)
        }
        buttonThree.addAction(action, for: .touchUpInside)
    }
    
    func actionButtonFour(){
        let action = UIAction {_ in
            self.action(sender: self.buttonFour)
        }
        buttonFour.addAction(action, for: .touchUpInside)
    }
    
    func actionButtonFive(){
        let action = UIAction {_ in
            self.action(sender: self.buttonFive)
        }
        buttonFive.addAction(action, for: .touchUpInside)
    }
    
    func actionButtonSix(){
        let action = UIAction {_ in
            self.action(sender: self.buttonSix)
        }
        buttonSix.addAction(action, for: .touchUpInside)
    }
    
    func actionButtonSeven(){
        let action = UIAction {_ in
            self.action(sender: self.buttonSeven)
        }
        buttonSeven.addAction(action, for: .touchUpInside)
    }
    
    func actionButtonEight(){
        let action = UIAction {_ in
            self.action(sender: self.buttonEight)
        }
        buttonEight.addAction(action, for: .touchUpInside)
    }
    
    func actionButtonNine(){
        let action = UIAction {_ in
            self.action(sender: self.buttonNine)
        }
        buttonNine.addAction(action, for: .touchUpInside)
    }
    
    func actionButtonZero(){
        let action = UIAction {_ in
            self.action(sender: self.buttonZero)
        }
        buttonZero.addAction(action, for: .touchUpInside)
    }
    
    func actionButtonDelete(){
        let action = UIAction {_ in
            self.action(sender: self.buttonDelete)
        }
        buttonDelete.addAction(action, for: .touchUpInside)
    }
    
    func actionButtonEnter(){
        let action = UIAction {_ in
            self.action(sender: self.buttonEnter)
        }
        buttonEnter.addAction(action, for: .touchUpInside)
    }
    
    func checkPass(string: String){
        if switcher == 0 {
            if string.count == 0 {
                dotEmptyOne.image = .dot
                buttonEnter.isEnabled = false
                loopForButtons()
            } else if string.count == 1 {
                dotEmptyOne.image = .dotFull
                dotEmptyTwo.image = .dot
                buttonEnter.isEnabled = false
                loopForButtons()
            } else if string.count == 2 {
                dotEmptyTwo.image = .dotFull
                dotEmptyThree.image = .dot
                buttonEnter.isEnabled = false
                loopForButtons()
            } else if string.count == 3 {
                dotEmptyThree.image = .dotFull
                dotEmptyFour.image = .dot
                buttonEnter.isEnabled = false
                loopForButtons()
            } else if string.count == 4 {
                dotEmptyFour.image = .dotFull
                buttonEnter.isEnabled = true
                loopForButtons()
                labelWelcom.text = "Password ready, push Enter".localized
            } else {
                return
            }
        } else if switcher == 1 {
            if string.count == 0 {
                dotEmptyOne.image = .dot
            } else if string.count == 1 {
                dotEmptyOne.image = .dotFull
                dotEmptyTwo.image = .dot
            } else if string.count == 2 {
                dotEmptyTwo.image = .dotFull
                dotEmptyThree.image = .dot
            } else if string.count == 3 {
                dotEmptyThree.image = .dotFull
                dotEmptyFour.image = .dot
            } else if string.count == 4 {
                dotEmptyFour.image = .dotFull
                checkPassword()
                
            } else {
                return
            }
        }
    }
    
    func enterNextPage(){
        navigationController?.pushViewController(ViewController2ImagesAll(), animated: true)
    }
    
    func loopForButtons(){
        if pass.count == 4 {
            for i in buttons {
                i.isEnabled = false
            }
        } else {
            for i in buttons {
                i.isEnabled = true
            }
            labelWelcom.text = "Welcome, Create Password".localized
        }
    }
    
    func saveData(){
        saver.save(pass)
    }
    
    private func loadData(){
        guard let password = saver.load(for: Keys.password) else {return}
        if password.count == 4 {
            labelWelcom.text = "Enter Password".localized
            labelMadePassword.isHidden = true
            buttonEnter.isHidden = true
            buttonDelete.isHidden = true
            switcher = 1
        }
    }
    
    private func checkPassword(){
        counterAnimation = 0
        guard let check = saver.load(for: Keys.password) else {return}
        if check == pass {
            enterNextPage()
        } else {
            pass.removeAll()
            labelWelcom.text = "Invalid Password".localized
            invalidPaswwordAnimation()
            //addImages()
        }
    }
    
    func invalidPaswwordAnimation() {
        counterAnimation += 1
        if counterAnimation < 8 {
            viewForPassword.snp.remakeConstraints { make in
                make.left.equalToSuperview().offset(bigStandartoffset+10)
                make.right.equalToSuperview().inset(bigStandartoffset+10)
                make.height.equalTo(viewForPassword.snp.width).dividedBy(5.4)
                make.centerY.equalToSuperview()
            }
            UIView.animate(withDuration: 0.1) {
                self.view.layoutIfNeeded()
            } completion: { _ in
                self.invalidPaswwordAnimation2()
                if self.counterAnimation < 6 {
                    self.addImages()
                }
            }
            
        }
    }
        
        func invalidPaswwordAnimation2() {
            counterAnimation += 1
            if counterAnimation < 7 {
                viewForPassword.snp.remakeConstraints { make in
                    make.left.equalToSuperview().offset(bigStandartoffset-10)
                    make.right.equalToSuperview().inset(bigStandartoffset-10)
                    make.height.equalTo(viewForPassword.snp.width).dividedBy(5.4)
                    make.centerY.equalToSuperview()
                }
                UIView.animate(withDuration: 0.1) {
                    self.view.layoutIfNeeded()
                } completion: { _ in
                    self.invalidPaswwordAnimation()
                }

            }
    }
    
   

}

