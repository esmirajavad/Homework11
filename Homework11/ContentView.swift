/*:
 ## CIS137 iOS/SWIFT Programming
 
 ## Homework 11
 
 Student: Esmira Babayeva
 
 Instructor: Hellen Pacheco
 
 21 October, 2025
 
 App using TabView.
 Each tap contains picture,
 holiday name, short description and
 recipe.
 json file used to store the data
 used in the app
 
 ContenView.swift

 */




import SwiftUI

struct ContentView: View {
    let holidays: [Holiday] = Bundle.main.decode("holidays.json")

    var body: some View {
        NavigationStack {
            TabView {
                ForEach(holidays) { holiday in
                    List {
                        // Holiday name and image with description
                        VStack(spacing: 12) {
                            Text(holiday.name)
                                .font(.title)
                                .bold()

                            Image(holiday.image)
                                .resizable()
                                .scaledToFit()
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                                .shadow(radius: 5)

                            Text(holiday.about)
                                .font(.body)
                                .multilineTextAlignment(.center)
                                .padding(.vertical, 4)
                        }
                        // Align VStack content
                        .frame(maxWidth: .infinity, alignment: .center)

                        // Recipes
                        Section {
                            Text("Sweet Recipes")
                                .font(.headline)
                                .padding(.top, 8)
                            // Align the text
                                .frame(maxWidth: .infinity, alignment: .center)
                            
                            
                            ForEach(holiday.recipes) { recipe in
                                NavigationLink(recipe.title) {
                                    RecipeDetailView(holidayName: holiday.name, recipe: recipe)
                                }
                            }
                        }
                    }
                    .listSectionSpacing(17) // spacing between sections
                    .navigationTitle(holiday.name)
                    .tabItem { Text(holiday.name) }
                }
            }
        }
    }
}

#Preview { ContentView() }
