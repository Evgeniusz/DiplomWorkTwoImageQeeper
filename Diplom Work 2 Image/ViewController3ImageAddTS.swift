//
//  ViewController2ImageAddTS.swift
//  Diplom Work 2 Image
//
//  Created by Apple on 22.01.26.
//

import UIKit

class ViewController3ImageAddTS: UIViewController {
    
    var index = 0
    var userArray = [String]()
    var array: [UIImage?] = []
    let saver = SaveLoadManager()
    let standartInset: CGFloat = 16
    var arrayMetaData = [metaData]()
    var tapRecognizer = UITapGestureRecognizer()
    var keyBoardHeight: CGFloat = 0
    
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
    
    private let descriptionLabel: UITextField = {
        let field = UITextField()
        field.placeholder = "add description".localized
        field.textAlignment = .center
        field.borderStyle = .line
        return field
    }()
    
    private let imageViewFirst: UIImageView = {
        let image = UIImageView()
        image.contentMode = .scaleAspectFit
        image.backgroundColor = .lightGray
        return image
    }()
    
    private let buttonBack: UIButton = {
        let button = UIButton()
        button.setTitle("< Back".localized, for: .normal)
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
    
    let buttonAdd: UIButton = {
        let button = UIButton(type: .system)
        button.tintColor = .white
//        button.setImage(.plus, for: .normal)
        button.setTitle("ADD IMAGE".localized, for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 30, weight: .bold)
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        start()
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    func start(){
        checkButtonAdd()
        allViewsAdded()
        allConstraintsAdded()
        loadDataArray()
        imageShow()
        buttonLikeAction()
        butonBackAction()
        buttonAdd.isEnabled = true
        //checkConditionsMetaData(index)
        descriptionLabel.delegate = self
        tapRecognizerFunc()
        tryToWorkWithNotifications()
        buttonAddAction()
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
        view.addSubview(buttonAdd)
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
            make.left.equalTo(generalView.snp.left).offset(standartInset)
            make.right.equalTo(generalView.snp.right).inset(standartInset)
            make.centerY.equalTo(generalView.snp.centerY)
            make.height.equalTo(imageViewFirst.snp.width)
        }
        
        imageViewFirst.layer.borderColor = .init(red: 0, green: 0, blue: 0, alpha: 1)
        imageViewFirst.layer.borderWidth = 1
        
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
        
        buttonAdd.snp.makeConstraints { make in
            make.center.equalTo(imageViewFirst)
            make.width.height.equalTo(imageViewFirst)
        }
    }
    
    func checkButtonAdd(){
        if buttonAdd.isEnabled == true {
            buttonLike.isEnabled = false
            descriptionLabel.isEnabled = false
        }
    }
    
    func moveScreenWhenWriting(){
        generalView.snp.remakeConstraints { make in
            make.left.right.equalToSuperview()
            make.height.equalToSuperview()
            make.bottom.equalToSuperview().inset(keyBoardHeight)
        }
        
        UIView.animate(withDuration: 0.3) {
            self.view.layoutIfNeeded()
        }
    }
    
    func moveScreenWhenEditingStop(){
        generalView.snp.remakeConstraints { make in
            make.left.right.equalToSuperview()
            make.height.equalToSuperview()
            make.bottom.equalToSuperview()
        }
        
        UIView.animate(withDuration: 0.3) {
            self.view.layoutIfNeeded()
        }
    }
    
    func tryToWorkWithNotifications(){
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide), name: UIResponder.keyboardWillHideNotification, object: nil)
    }
    
    @objc func keyboardWillShow(_ notification: Notification){
        if let keyBoardFrame = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect {
            keyBoardHeight = keyBoardFrame.height
            moveScreenWhenWriting()
        }
    }
    
    @objc func keyboardWillHide(_ notificator: Notification) {
        keyBoardHeight = 0
        moveScreenWhenEditingStop()
    }
    
    func imageShow(){
//        imageViewFirst.image = array[index]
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
            self.saver.saveMetaData(self.arrayMetaData)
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
   
    
    // MARK: Tap recognizer
    func tapRecognizerFunc(){
        tapRecognizer = UITapGestureRecognizer(target: self, action: #selector(tapFunc))
        view.addGestureRecognizer(tapRecognizer)
    }
    
    @objc func tapFunc(){
        descriptionLabel.endEditing(true)
    }
    
    // MARK: work with MetaData
    func addTextToMetaData(_ index: Int){
        guard let newText = descriptionLabel.text else { return }
        arrayMetaData[index].text = newText
        saver.saveMetaData(arrayMetaData)
    }
    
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
    
    private func imagePicker(_ source: UIImagePickerController.SourceType) {
        let picker = UIImagePickerController()
        picker.delegate = self
        picker.sourceType = source
        present(picker, animated: true)
    }
    
    private func imagePickerAction(){
        let action = UIAlertController(title: "Choose Photo".localized, message: nil, preferredStyle: .actionSheet)
        
        let camera = UIAlertAction(title: "Camera".localized, style: .default) {[weak self] _ in
            self?.imagePicker(.camera)
        }
        
        let memory = UIAlertAction(title: "Library".localized, style: .default) {[weak self] _ in
            self?.imagePicker(.savedPhotosAlbum)
        }
        
        let cancel = UIAlertAction(title: "Cancel".localized, style: .cancel)
        
        action.addAction(camera)
        action.addAction(memory)
        action.addAction(cancel)
        
        present(action, animated: true)
    }
    
    func buttonAddAction(){
        let action = UIAction {_ in
            self.imagePickerAction()
        }
        buttonAdd.addAction(action, for: .touchUpInside)
    }
    
}

extension ViewController3ImageAddTS: UITextFieldDelegate {
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        
        return true
    }
    
    func textFieldShouldEndEditing(_ textField: UITextField) -> Bool {
        descriptionLabel.endEditing(true)
        guard let enteredText = descriptionLabel.text else {
            return true
        }
        addTextToMetaData(index)
        return true
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        descriptionLabel.endEditing(true)
        guard let enteredText = descriptionLabel.text else {
            return true
        }
        addTextToMetaData(index)
        
        return true
    }
}

extension ViewController3ImageAddTS: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]){
        guard let image = info[UIImagePickerController.InfoKey.originalImage] as? UIImage else {return}
        guard let imageSave = saver.saveImage(image: image) else {return}
        array.append(image)
        let newMetaData = metaData(image: imageSave, text: "", like: false)
        arrayMetaData.append(newMetaData)
        saver.saveMetaData(arrayMetaData)
        index = arrayMetaData.count - 1
        buttonAdd.isHidden = true
        buttonLike.isEnabled = true
        descriptionLabel.isEnabled = true
        imageViewFirst.backgroundColor = .clear
        imageViewFirst.layer.borderWidth = 0
        imageViewFirst.image = array[index]
        picker .dismiss(animated: true)
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController){
        picker.dismiss(animated: true)
    }
}
