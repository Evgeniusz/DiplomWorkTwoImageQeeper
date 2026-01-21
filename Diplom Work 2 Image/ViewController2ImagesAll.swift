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
        button.setTitle("ADD IMAGE", for: .normal)
        button.setTitleColor(.white, for: .normal)
        return button
    }()
    
    let standartOffset: CGFloat = 16
    let bigStandartOffset: CGFloat = 60
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        loadDataArray()
        configureView()
        addImageButtonAction()
        
    }
    
    func loadDataArray(){
        guard let data = saver.loadArrayImagesNames(for: Keys.array) else {return}
        userArray = data
        for i in userArray {
            guard let someImage = saver.loadImage(name: i) else {return}
            array.append(someImage)
        }
    }
    
    private func configureView(){
        view.addSubview(collectionView)
        collectionView.snp.makeConstraints { make in
            make.left.equalToSuperview().offset(standartOffset)
            make.top.equalToSuperview().offset(bigStandartOffset)
            make.right.bottom.equalToSuperview().inset(standartOffset)
        }
        collectionView.isUserInteractionEnabled = true
    }
    
    private func addImageButtonAction(){
        let action = UIAction{_ in
            self.imagePickerAction()
        }
        buttonAdd.addAction(action, for: .touchUpInside)
    }
    
    private func imagePicker(_ source: UIImagePickerController.SourceType) {
        let picker = UIImagePickerController()
        picker.delegate = self
        picker.sourceType = source
        present(picker, animated: true)
    }
    
    private func imagePickerAction(){
        let action = UIAlertController(title: "Choose Photo", message: nil, preferredStyle: .actionSheet)
        
        let camera = UIAlertAction(title: "Camera", style: .default) {[weak self] _ in
            self?.imagePicker(.camera)
        }
        
        let memory = UIAlertAction(title: "Library", style: .default) {[weak self] _ in
            self?.imagePicker(.savedPhotosAlbum)
        }
        
        let cancel = UIAlertAction(title: "Cancel", style: .cancel)
        
        action.addAction(camera)
        action.addAction(memory)
        action.addAction(cancel)
        
        present(action, animated: true)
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
        let controller = ViewController3ImagesLook()
        controller.index = indexPath.item-1
        navigationController?.pushViewController(controller, animated: true)
    }
}

extension ViewController2ImagesAll: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]){
        guard let image = info[UIImagePickerController.InfoKey.originalImage] as? UIImage else {return}
        guard let imageSave = saver.saveImage(image: image) else {return}
        userArray.append(imageSave)
        saver.saveArrayImagesNames(array: userArray)
        array.append(image)
        collectionView.reloadData()
        
        picker .dismiss(animated: true)
    }
    
    func imagePickerControllerDidCancel(_ picker: UIImagePickerController){
        picker.dismiss(animated: true)
    }
}
