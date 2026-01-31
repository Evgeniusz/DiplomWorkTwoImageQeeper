//
//  ViewController2.swift
//  Diplom Work 2 Image
//
//  Created by Apple on 14.01.26.
//

import UIKit
import SnapKit

class ViewController2ImagesAll: UIViewController {
    
    let saver = SaveLoadManager()
    var array = [UIImage(named: "add")]
    var userArray = [String]()
    var arrayMetaData = [metaData]()
    var condition = "technicalTask"
    
    private let generalView: UIView = {
        let view = UIView()
        return view
    }()
    
    private let topView: UIView = {
        let view = UIView()
        return view
    }()
    
    private let buttonClassicMode: UIButton = {
        let button = UIButton()
        button.setTitle("Classic".localized, for: .normal)
        button.setTitleColor(.lightGray, for: .normal)
        button.contentVerticalAlignment = .bottom
        button.contentHorizontalAlignment = .left
        button.titleLabel?.font = .systemFont(ofSize: 13)
        return button
    }()
    
    private let buttonGeneralMode: UIButton = {
        let button = UIButton()
        button.setTitle("General".localized, for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.contentVerticalAlignment = .bottom
        button.contentHorizontalAlignment = .right
        button.titleLabel?.font = .systemFont(ofSize: 13)
        return button
    }()
    
    lazy var collectionView : UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        let view = UICollectionView(frame: .zero, collectionViewLayout: layout)
        view.register(ImageCellConfigure.self, forCellWithReuseIdentifier: ImageCellConfigure.identifier)
        view.delegate = self
        view.dataSource = self
        return view
    }()
    
    let buttonAdd: UIButton = {
        let button = UIButton(type: .system)
        button.tintColor = .white
//        button.setImage(.plus, for: .normal)
        button.setTitle("ADD IMAGE".localized, for: .normal)
        button.setTitleColor(.white, for: .normal)
        return button
    }()
    
    let standartOffset: CGFloat = 16
    let bigStandartOffset: CGFloat = 75
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        loadDataArray()
        configureView()
        addImageButtonAction()
        modeClassicAction()
        modeGeneralAction()
    }
    
    deinit {
        NotificationCenter.default.removeObserver(self)
    }
    
    
    func loadDataArray(){
        //here two
//        guard let data = saver.loadArrayImagesNames(for: Keys.array) else {return}
//        userArray = data
        //
        guard let data = saver.loadMetaData() else {return}
        arrayMetaData = data
//        for i in userArray {
//            guard let someImage = saver.loadImage(name: i) else {return}
//            array.append(someImage)
//        }
        for i in arrayMetaData{
            guard let imageS = saver.loadImage(name: i.image) else {return}
            array.append(imageS)
        }
        // check condition load
        guard let conditionLoad = saver.loadConditionApp(for: Keys.condition) else {return}
        condition = conditionLoad
    }
    
    private func configureView(){
        addSubviews()
        allConstraints()
        collectionView.isUserInteractionEnabled = true
        checkState()
    }
    
    private func addSubviews(){
        view.addSubview(generalView)
        generalView.addSubview(topView)
        topView.addSubview(buttonGeneralMode)
        topView.addSubview(buttonClassicMode)
        view.addSubview(collectionView)
    }
    
    private func allConstraints(){
        generalView.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        topView.snp.makeConstraints { make in
            make.top.left.right.equalToSuperview()
            make.height.equalTo(bigStandartOffset)
        }
        
        collectionView.snp.makeConstraints { make in
            make.left.equalTo(generalView.snp.left).offset(standartOffset)
            make.top.equalTo(topView.snp.bottom)
            make.right.bottom.equalTo(generalView).inset(standartOffset)
        }
        
        buttonClassicMode.snp.makeConstraints { make in
            make.bottom.equalToSuperview()
            make.left.equalTo(topView.snp.centerX).offset(5)
            make.width.equalTo(topView.snp.width).dividedBy(4)
            make.height.equalTo(topView.snp.height).dividedBy(2)
        }
        
        buttonGeneralMode.snp.makeConstraints { make in
            make.bottom.equalToSuperview()
            make.right.equalTo(topView.snp.centerX).inset(5)
            make.width.equalTo(topView.snp.width).dividedBy(4)
            make.height.equalTo(topView.snp.height).dividedBy(2)
        }
    }
    
    private func addImageButtonAction(){
            let action = UIAction{_ in
                if self.condition == "classic" {
                    self.imagePickerAction()
                } else {
                    let controller = ViewController3ImageAddTS()
                    self.navigationController?.pushViewController(controller, animated: true)
                }
            }
       
        buttonAdd.addAction(action, for: .touchUpInside)
    }
    
    private func modeGeneralAction() {
        let action = UIAction {_ in
            self.condition = "technicalTask"
            self.saver.saveConditionApp(self.condition)
            self.checkState()
        }
        buttonGeneralMode.addAction(action, for: .touchUpInside)
    }
    
    private func modeClassicAction(){
        let action = UIAction {_ in
            self.condition = "classic"
            self.saver.saveConditionApp(self.condition)
            self.checkState()
        }
        buttonClassicMode.addAction(action, for: .touchUpInside)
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
    
    func checkState(){
        if condition == "technicalTask"  {
            buttonClassicMode.setTitleColor(.lightGray, for: .normal)
            buttonGeneralMode.setTitleColor(.black, for: .normal)
        } else {
            buttonClassicMode.setTitleColor(.black, for: .normal)
            buttonGeneralMode.setTitleColor(.lightGray, for: .normal)
        }
    }
}

extension ViewController2ImagesAll: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        array.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: ImageCellConfigure.identifier, for: indexPath) as? ImageCellConfigure else { return UICollectionViewCell()}
        
        if let item = array[indexPath.item] {
            cell.configureImage(with: item)
            if item == array[0] {
                cell.contentView.addSubview(buttonAdd)
                buttonAdd.snp.makeConstraints { make in
                    make.edges.equalToSuperview()
                }
                cell.contentView.bringSubviewToFront(buttonAdd)
                cell.contentView.isUserInteractionEnabled = true
            }
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        16
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = (collectionView.frame.width - 32) / 3
        let height = width//(width/4)*3
        return CGSize(width: width, height: height)
    }
    func collectionView(_ collectionView: UICollectionView, canPerformPrimaryActionForItemAt indexPath: IndexPath) -> Bool {
        return true
    }
    
    func collectionView(_ collectionView: UICollectionView, performPrimaryActionForItemAt indexPath: IndexPath){
        if condition == "classic" {
            let controller = ViewController3ImagesLook()
            controller.index = indexPath.item-1
            navigationController?.pushViewController(controller, animated: true)
        } else {
            let controller = ViewController4ImagesFavorite()
            controller.index = indexPath.item-1
            navigationController?.pushViewController(controller, animated: true)
        }
    }
}

extension ViewController2ImagesAll: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]){
        guard let image = info[UIImagePickerController.InfoKey.originalImage] as? UIImage else {return}
        guard let imageSave = saver.saveImage(image: image) else {return}
        //here i think is unnecessary
//        userArray.append(imageSave)
//        saver.saveArrayImagesNames(array: userArray)
        //
        array.append(image)
        collectionView.reloadData()
        //tryToAddMetaData
        let newMetaData = metaData(image: imageSave, text: "", like: false)
        arrayMetaData.append(newMetaData)
        saver.saveMetaData(arrayMetaData)
        picker .dismiss(animated: true)
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController){
        picker.dismiss(animated: true)
    }
}
