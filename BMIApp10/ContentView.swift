//
//  ContentView.swift
//  BNIApp11
//
//  Created by USER922-11 on 22/11/2568 BE.
//

import SwiftUI

struct ContentView: View {
    
    @State var weight = ""
    @State var height = ""
    
    @State var result:Double = 0
    @State var resulText = ""
    
    func CalBMI(){
        let w = Double(weight) ?? 0
        let h = Double(height) ?? 0
        var hm:Double = 0
        hm = h/100
        
        result = w/(hm+hm)
        if(result < 18.5){
            resulText = "ผอม"
        }
        else if (result < 22.99){
            resulText = "ปกติ"
        }
        else if (result < 24.99){
            resulText = "ท้วม"
        }
        else if (result < 29.99){
            resulText = "อ้วน"
        }
        else if (result < 39.99){
            resulText = "อ้วนมาก"
        }
        else if (result < 40){
            resulText = "อ้วนมากๆ"
        }

    }
    var body: some View {
        ZStack{
            LinearGradient(colors: [.red, .green], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            
            VStack(spacing: 20){
                Text("BMI Calculator")
                
                    .foregroundStyle(.white)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("คำนวณดัชนีมวลกาย")
                
                    .foregroundStyle(.white)
                    .font(.title2)
                    .fontWeight(.semibold)
                
                HStack{
                    Text("น้ำหนัก (kg)")
                    
                        .foregroundStyle(.white)
                    
                    TextField("กรุณากรอกน้ำหนัก", text: $weight)
                        
                        .padding()
                        .background(.white)
                        .cornerRadius(12)
                        .keyboardType(.decimalPad)
                }
                .padding(.horizontal)
                
                HStack{
                    Text("ส่วนสูง (cm)")
                        .foregroundStyle(.white)
                    
                    TextField("กรุณากรอกส่วนสูง", text: $height)
                        .padding()
                        .background(.white)
                        .cornerRadius(12)
                        .keyboardType(.decimalPad)
                }
                .padding(.horizontal)
                
                Button(action: {
                    CalBMI()
                }, label: {
                    Text("คำนวณ BMI")
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.white)
                        .cornerRadius(12)
                        .foregroundStyle(.blue)
                        .font(.headline)
                })
                .padding(.horizontal)
               
                VStack{
                    Text("ผลลัพธ์")
                        .foregroundStyle(.white)
                    Text("\(result)")
                        .foregroundStyle(.white)
                        .font(.title)
                    Text("\(resulText)")
                        .foregroundStyle(.white)
                        .font(.largeTitle)
                }
                .padding()
                .background(.green.opacity(1))
                .cornerRadius(30)
                
                
             
                VStack(spacing: 12) {
                  
                    Text("เกณฑ์การแปรผล")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundStyle(.white)
                    
                    VStack(alignment: .leading, spacing: 10) {
                       
                         HStack {
                            Text(" <18.5")
                            Spacer()
                            Text(" ผอม")
                            Spacer()
                            Text("+")
                        }
                        HStack {
                            Text("18.5 - 22.99")
                            Spacer()
                            Text(" ปกติ")
                            Spacer()
                            Text("น้อย")
                    
                        }
                        HStack {
                            Text("23 - 24.99")
                            Spacer()
                            Text("ท้วม")
                            Spacer()
                            Text("+")
                      
                        }
                        HStack {
                            Text("25 - 29.99")
                            Spacer()
                            Text(" อ้วน")
                            Spacer()
                            Text("++")
                      
                        }
                        HStack {
                            Text("30 - 39.99")
                            Spacer()
                            Text("          อ้วนมาก")
                            Spacer()
                            Text("+++")
                      
                        }
                        HStack {
                            Text("> 40")
                            Spacer()
                            Text("                         อ้วนมากๆ")
                            Spacer()
                            Text("++++")
                        }
                    }
                    .foregroundStyle(.white)
                    .font(.system(size: 18))
                }
                .padding()
                .background(Color.white.opacity(0.3))
                .cornerRadius(20)
                .padding(.horizontal)
                .padding(.bottom)
            }
        }
    }

}

#Preview {
    ContentView()
}
