

import SwiftUI

struct ClassDetailView: View {
    let pranaClass: PranaClass
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                Image(pranaClass.imageName)
                    .resizable()
                    .scaledToFit()
                    .cornerRadius(15)
                
                Text(pranaClass.name)
                    .font(.title)
                    .padding(.top)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .bold()
                    .padding(.bottom, 10)

                
                Text("Maestro: \(pranaClass.instructor)")
                    .padding(.bottom, 2)

                Text("Horario: \(pranaClass.schedule)")
                    .padding(.bottom, 2)

                Text("Nivel: \(pranaClass.level)")
                    .padding(.bottom, 2)

                Text("Tipo: \(pranaClass.type)")
                    .padding(.bottom, 2)

                Text("Lugar: \(pranaClass.location)")
                    .padding(.bottom, 10)
                
                Text(pranaClass.description)
            }
            .padding()
        }
    }
}
