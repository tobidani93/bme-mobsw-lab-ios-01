//
//  ContentView.swift
//  iCalculatorPro
//
//  Created by Daniel Tobias on 2026. 02. 26..
//

import SwiftUI

enum OperationType: String, CaseIterable, Identifiable {
    case add = "+"
    case subtract = "-"
    case multiply = "*"
    case divide = "/"
    
    var id: String { self.rawValue }
}

struct ContentView: View {
    
    @State private var operand1: String = ""
    @State private var operand2: String = ""
    @State private var result: String = "Result"
    @State private var selectedOperation = OperationType.add
    
    var body: some View {
        VStack {
            Text("iCalculator Pro")
                .font(.largeTitle)
                .padding()
            
            Spacer()
            
            TextField("1. operandus", text: $operand1)
                .padding(.horizontal)
            
            Picker("Operation", selection: $selectedOperation){
                ForEach(OperationType.allCases) { operation in
                    Text(operation.rawValue).tag(operation)
                }
            }
                .pickerStyle(.segmented)
                .padding()
                       
            TextField("2. operandus", text: $operand2)
                .padding(.horizontal)
            
            Button {
                if let o1 = Float(operand1), let o2 = Float(operand2) {
                    //self.result = String(o1 + o2)
                    switch(selectedOperation){
                    case .add:
                        self.result = String(o1 + o2)
                    case .subtract:
                        self.result = String(o1 - o2)
                    case .multiply:
                        self.result = String(o1 * o2)
                    case .divide:
                        if o2 == 0 {
                            self.result = String("err")
                        } else {
                            self.result = String(o1 / o2)
                        }
                    }
                }
            } label: {
                Text("=")
                    .frame(width: 100, height: 30, alignment: .center)
                    //.overlay(
                    //    RoundedRectangle(cornerRadius: 15).stroke(.black, lineWidth: 1)
                    //)
            }.buttonStyle(.borderedProminent).buttonBorderShape(.capsule).tint(Color.purple)
            
            Text("\(result)")
            
        }.textFieldStyle(.roundedBorder)
    }
}

#Preview {
    ContentView()
}
