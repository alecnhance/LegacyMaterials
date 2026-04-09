import SwiftUI

protocol Consumable {
    var name: String { get }
    var pictureURL: String { get }
    var color: Color { get }
    var description: String { get }
}

struct Food: Identifiable, Consumable {
    var id: UUID = UUID()
    var name: String
    var pictureURL: String
    var color: Color
    var description: String
    var ounces: Double
}

struct Drink: Identifiable, Consumable {
    var id: UUID = UUID()
    var name: String
    var pictureURL: String
    var color: Color
    var description: String
    var liquidOunces: Double
}




struct ContentView: View {
    var foods: [Food] = [
            Food(name: "Pizza",
                 pictureURL: "takeoutbag.and.cup.and.straw.fill",
                 color: .orange,
                 description: "Cheesy slices with crispy crust", ounces: 10)
        ]
    var drinks: [Drink] = [Drink(name: "Coffee",
                                pictureURL: "cup.and.saucer.fill",
                                color: .brown,
                                description: "Cold brew with creamy foam", liquidOunces: 10)]
    @State var boolean: Bool = true
    var body: some View {
        VStack {
            Text("What I eat").bold().font(.largeTitle)
            ForEach(foods, id: \.id) { food in
                ConsumableCard(food: food)
            }
            ForEach(drinks, id: \.id) { food in
                ConsumableCard(food: food)
            }
            Button {
                boolean.toggle()
            } label: {
                Text("press")
            }
            Spacer()
        }.sheet(isPresented: $boolean, content: {
            VStack {
                Text("Hello")
            }
        })
    }
}

struct ConsumableCard: View {
    var food: Consumable
    var body: some View {
        VStack {
            HStack {
                VStack {
                    Text(food.name)
                    Image(systemName: food.pictureURL).foregroundStyle(food.color)
                }
                Spacer()
                Text(food.description).font(.caption)
                Spacer()
                Button {
                    
                } label: {
                    Image(systemName: "chevron.right")
                }
            }
        }.frame(width: UIScreen.main.bounds.width * 0.7).padding().background {
            RoundedRectangle(cornerRadius: 10).stroke(.black)
                
        }
    }
}
