
import SwiftUI
import Wisp

struct TransitionTestView: View {

    struct Item: Identifiable {
        let id = UUID()
        let title: String
        let color: Color
    }

    let items: [Item] = [
        Item(title: "Yoga Poses", color: .blue),
        Item(title: "Meditation", color: .green),
        Item(title: "Community", color: .orange),
        Item(title: "Profile", color: .purple)
    ]

    var body: some View {
        NavigationView {
            WispCollectionWrapper(items: items)
                .navigationTitle("Transitions")
        }
    }
}

struct TransitionTestView_Previews: PreviewProvider {
    static var previews: some View {
        TransitionTestView()
    }
}

class MyCell: UICollectionViewCell {
    private var currentItem: TransitionTestView.Item?

    func configure(with item: TransitionTestView.Item) {
        if currentItem?.id != item.id {
            currentItem = item
            contentConfiguration = UIHostingConfiguration {
                VStack(spacing: 8) {
                    Text(item.title)
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(item.color)
                        .cornerRadius(12)
                }
                .padding(.horizontal)
            }
        }
    }
}

class WispCollectionViewController: UIViewController, UICollectionViewDataSource, UICollectionViewDelegate {
    
    let items: [TransitionTestView.Item]
    let collectionView: WispableCollectionView

    init(items: [TransitionTestView.Item]) {
        self.items = items

        // Layout: single vertical group with fixed height items
        let layoutSection = {
            let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0),
                                                  heightDimension: .absolute(80))
            let item = NSCollectionLayoutItem(layoutSize: itemSize)

            let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0),
                                                   heightDimension: .absolute(80))
            let group = NSCollectionLayoutGroup.vertical(layoutSize: groupSize, subitems: [item])

            let section = NSCollectionLayoutSection(group: group)
            section.interGroupSpacing = 10
            section.contentInsets = NSDirectionalEdgeInsets(top: 16, leading: 16, bottom: 16, trailing: 16)
            return section
        }

        self.collectionView = WispableCollectionView(frame: .zero, section: layoutSection())
        super.init(nibName: nil, bundle: nil)
        self.collectionView.dataSource = self
        self.collectionView.delegate = self
        self.collectionView.register(MyCell.self, forCellWithReuseIdentifier: "Cell")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.addSubview(collectionView)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.topAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
        ])
    }

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return items.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "Cell", for: indexPath) as! MyCell
        cell.configure(with: items[indexPath.item])
        return cell
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let destinationVC = UIHostingController(rootView: Text("Navigated to \(items[indexPath.item].title)"))
        if let wispable = collectionView as? WispableCollectionView {
            wisp.present(destinationVC, collectionView: wispable, at: indexPath)
        }
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

struct WispCollectionWrapper: UIViewControllerRepresentable {
    let items: [TransitionTestView.Item]

    func makeUIViewController(context: Context) -> WispCollectionViewController {
        return WispCollectionViewController(items: items)
    }

    func updateUIViewController(_ uiViewController: WispCollectionViewController, context: Context) {
        // Reload logic if needed
    }
}
