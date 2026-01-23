//
//  ViewController4ImagesFavorite.swift
//  Diplom Work 2 Image
//
//  Created by Apple on 14.01.26.
//

import UIKit
import SnapKit

class ViewController4ImagesFavorite: UIViewController {
    
    var index = 0
    var userArray = [String]()
    var array: [UIImage?] = []
    let saver = SaveLoadManager()
    var recognizerLeft = UISwipeGestureRecognizer()
    var recognizerRight = UISwipeGestureRecognizer()
    var viewGhost = UIImageView()
    var directionForSwipes = Int()
    let standartInset: CGFloat = 16
    var arrayMetaData = [metaData]()
 
    
    private let generalView: UIView = {
        let view = UIView()
        return view
    }()
    
    private let viewForNavigationGeneral: UIView = {
        let view = UIView()
        return view
    }()
    
    private let viewForButtonBack: UIView = {
        let view = UIView()
        return view
    }()
    
    private let viewForFavoriteImage: UIView = {
        let view = UIView()
        return view
    }()
    
    private let viewForExit: UIView = {
        let view = UIView()
        return view
    }()
    
    private let viewForBigFoto: UIView = {
        let view = UIView()
        return view
    }()
    
    private let viewForLabelDescription: UIView = {
        let view = UIView()
        return view
    }()
    
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.textColor = .black
        label.numberOfLines = 0
        return label
    }()
    
    private let imageViewFirst: UIImageView = {
        let image = UIImageView()
        image.contentMode = .scaleAspectFill
        image.clipsToBounds = true
        return image
    }()
    
    private let buttonBack: UIButton = {
        let button = UIButton()
        button.setTitle("< Back", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.contentHorizontalAlignment = .left
        button.contentVerticalAlignment = .bottom
        return button
    }()
    
    private let buttonLike: UIButton = {
        let button = UIButton()
        button.setImage(.heartEmpty, for: .normal)
        button.contentHorizontalAlignment = .right
        button.contentVerticalAlignment = .bottom
        button.imageView?.accessibilityIdentifier = "heartEmpty"
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        start()
    }
    
    func start(){
        allViewsAdded()
        allConstraintsAdded()
        loadDataArray()
        imageShow()
        swipeLeft()
        swipeRight()
        buttonLikeAction()
        butonBackAction()
        checkConditionsMetaData(index)
    }
    
    func allViewsAdded() {
        view.addSubview(generalView)
        generalView.addSubview(viewForNavigationGeneral)
        viewForNavigationGeneral.addSubview(viewForButtonBack)
        viewForNavigationGeneral.addSubview(viewForFavoriteImage)
        viewForNavigationGeneral.addSubview(viewForExit)
        generalView.addSubview(viewForBigFoto)
        view.addSubview(imageViewFirst)
        generalView.addSubview(viewForLabelDescription)
        viewForLabelDescription.addSubview(descriptionLabel)
        view.isUserInteractionEnabled = true
        generalView.isUserInteractionEnabled = true
        viewForBigFoto.isUserInteractionEnabled = true
        imageViewFirst.isUserInteractionEnabled = true
        view.addSubview(buttonBack)
        view.addSubview(buttonLike)
    }
    
    func allConstraintsAdded(){
        generalView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        viewForBigFoto.snp.makeConstraints { make in
            make.left.right.equalToSuperview()
            make.centerY.equalToSuperview()
            make.height.equalTo(viewForBigFoto.snp.width).multipliedBy(1.35)
        }
        
        viewForNavigationGeneral.snp.makeConstraints { make in
            make.left.right.top.equalToSuperview()
            make.bottom.equalTo(viewForBigFoto.snp.top)
        }
        viewForLabelDescription.snp.makeConstraints { make in
            make.left.right.bottom.equalToSuperview()
            make.top.equalTo(viewForBigFoto.snp.bottom)
        }
        
        descriptionLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalToSuperview().offset(standartInset)
            make.width.equalToSuperview().dividedBy(1.3)
        }
        
        imageViewFirst.snp.makeConstraints { make in
            make.left.equalToSuperview().offset(standartInset)
            make.right.equalToSuperview().inset(standartInset)
            make.centerY.equalToSuperview()
            make.height.equalTo(imageViewFirst.snp.width)
        }
        
        viewForButtonBack.snp.makeConstraints { make in
            make.left.top.bottom.equalToSuperview()
        }
        viewForFavoriteImage.snp.makeConstraints { make in
            make.right.top.bottom.equalToSuperview()
            make.left.equalTo(viewForButtonBack.snp.right)
            make.width.equalTo(viewForButtonBack.snp.width)
        }
        
        buttonBack.snp.makeConstraints { make in
            make.bottom.equalTo(viewForButtonBack.snp.bottom).inset(standartInset)
            make.left.equalTo(viewForButtonBack.snp.left).offset(standartInset)
            make.width.equalTo(viewForButtonBack.snp.width).dividedBy(3)
            make.height.equalTo(buttonBack.snp.width).dividedBy(2)
        }
        
        buttonLike.snp.makeConstraints { make in
            make.bottom.equalTo(viewForFavoriteImage.snp.bottom).inset(standartInset)
            make.right.equalTo(viewForFavoriteImage.snp.right).inset(standartInset)
            make.height.equalTo(buttonBack.snp.height)
            make.width.equalTo(buttonBack.snp.height)
        }
    }
    
    
    func imageShow(){
        imageViewFirst.image = array[index]
    }
    
    func buttonLikeAction() {
        let action = UIAction {_ in
            if self.buttonLike.imageView?.accessibilityIdentifier == "heartEmpty" {
                self.buttonLike.setImage(.heartFull, for: .normal)
                self.buttonLike.imageView?.accessibilityIdentifier = "heartFull"
                self.addLike(self.index)
            } else {
                self.buttonLike.setImage(.heartEmpty, for: .normal)
                self.buttonLike.imageView?.accessibilityIdentifier = "heartEmpty"
                self.addDisslike(self.index)
            }
        }
        buttonLike.addAction(action, for: .touchUpInside)
    }
    
    func butonBackAction(){
        let action = UIAction {_ in
            self.navigationController?.pushViewController(ViewController2ImagesAll(), animated: true)
        }
        buttonBack.addAction(action, for: .touchUpInside)
    }
    
    //try to copy and run
    func loadDataArray(){
//        guard let data = saver.loadArrayImagesNames(for: Keys.array) else {return}
//        userArray = data
//        for i in userArray {
//            guard let someImage = saver.loadImage(name: i) else {return}
//            array.append(someImage)
//        }
        guard let data = saver.loadMetaData() else {return}
        arrayMetaData = data
        for i in arrayMetaData{
            guard let imageS = saver.loadImage(name: i.image) else {return}
            array.append(imageS)
        }
    }
    //MARK: SwipeRecognizer
    func swipeLeft(){
        recognizerLeft = UISwipeGestureRecognizer(target: self, action: #selector(swipeLeftDirection))
        recognizerLeft.direction = .left
        view.addGestureRecognizer(recognizerLeft)
    }
    
    func swipeRight(){
        recognizerRight = UISwipeGestureRecognizer(target: self, action: #selector(swipeRightDirection))
        recognizerRight.direction = .right
        view.addGestureRecognizer(recognizerRight)
    }
    
    @objc func swipeLeftDirection(){
        directionForSwipes = 0
        ghostViewAdded()
        ghostViewLeft()
        if index < array.count-1 {
            index += 1
        } else {
            index = 0
        }
        imageViewFirst.image = array[index]
        checkConditionsMetaData(index)
    }
    
    @objc func swipeRightDirection(){
        directionForSwipes = 1
        ghostViewAdded()
        ghostViewRight()
        if index > 0 {
            index -= 1
        } else {
            index = array.count-1
        }
        imageViewFirst.image = array[index]
        checkConditionsMetaData(index)
    }
    
    
    //MARK: View appear functions by swipe
    func ghostViewAdded(){
        view.addSubview(viewGhost)
        viewGhost.image = imageViewFirst.image
        viewGhost.contentMode = .scaleAspectFill
        viewGhost.clipsToBounds = true
        
        viewGhost.snp.makeConstraints { make in
            make.left.equalToSuperview().offset(standartInset)
            make.right.equalToSuperview().inset(standartInset)
            make.centerY.equalToSuperview()
            make.height.equalTo(imageViewFirst.snp.width)
        }
        if directionForSwipes == 0 {
            imageViewFirst.snp.remakeConstraints { make in
                make.left.equalTo(viewForBigFoto.snp.right)
                make.top.equalTo(viewGhost.snp.top)
                make.width.equalTo(viewGhost.snp.width)
                make.height.equalTo(viewGhost.snp.height)
            }
        } else {
            imageViewFirst.snp.remakeConstraints { make in
                make.right.equalTo(viewForBigFoto.snp.left).offset(-30)
                make.top.equalTo(viewGhost.snp.top)
                make.width.equalTo(viewGhost.snp.width)
                make.height.equalTo(viewGhost.snp.height)
            }
        }
        self.view.layoutIfNeeded()
    }
    
    func ghostViewLeft(){
        viewGhost.snp.remakeConstraints { make in
            make.right.equalTo(viewForBigFoto.snp.left)
            make.top.equalTo(imageViewFirst.snp.top)
            make.width.equalTo(imageViewFirst.snp.width)
            make.height.equalTo(imageViewFirst.snp.height)
        }
        
        imageViewFirst.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(standartInset)
            make.right.equalToSuperview().inset(standartInset)
            make.centerY.equalToSuperview()
            make.height.equalTo(imageViewFirst.snp.width)
        }
        
        
        UIView.animate(withDuration: 0.3) {
            self.view.layoutIfNeeded()
        } completion: { _ in
            self.viewGhost.removeFromSuperview()
        }
    }
    
    func ghostViewRight(){
        viewGhost.snp.remakeConstraints { make in
            make.left.equalTo(viewForBigFoto.snp.right)
            make.top.equalTo(imageViewFirst.snp.top)
            make.width.equalTo(imageViewFirst.snp.width)
            make.height.equalTo(imageViewFirst.snp.height)
        }
        
        imageViewFirst.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(standartInset)
            make.right.equalToSuperview().inset(standartInset)
            make.centerY.equalToSuperview()
            make.height.equalTo(imageViewFirst.snp.width)
        }
        
        
        UIView.animate(withDuration: 0.3) {
            self.view.layoutIfNeeded()
        } completion: { _ in
            self.viewGhost.removeFromSuperview()
        }
    }
    // MARK: work with MetaData

    func addLike(_ index: Int) {
        arrayMetaData[index].like = true
        saver.saveMetaData(arrayMetaData)
    }
    
    func addDisslike(_ index: Int) {
        arrayMetaData[index].like = false
        saver.saveMetaData(arrayMetaData)
    }
    
    func checkConditionsMetaData(_ index: Int){
        if arrayMetaData[index].text.isEmpty == false {
            descriptionLabel.text = arrayMetaData[index].text
        } else {
            descriptionLabel.text = ""
        }
        
        if arrayMetaData[index].like == true {
            buttonLike.setImage(.heartFull, for: .normal)
            buttonLike.imageView?.accessibilityIdentifier = "heartFull"
        } else {
            buttonLike.setImage(.heartEmpty, for: .normal)
            buttonLike.imageView?.accessibilityIdentifier = "heartEmpty"
        }
    }
    
}



