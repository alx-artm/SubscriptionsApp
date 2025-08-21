//
//  +Date.swift
//  testFunc
//
// 
//

import Foundation

let calendar = Calendar.current
let formatter = DateFormatter()

extension Date {
    
    //start end
    func monthStart() -> Date {
        calendar.dateInterval(of: .month, for: self)!.start
    }
    
    func monthEnd() -> Date {
        let date = calendar.dateInterval(of: .month, for: self)!.end
        return calendar.date(byAdding: .second, value: -1, to: date) ?? self
    }
    
    func dayStart() -> Date {
        calendar.dateInterval(of: .day, for: self)!.start
    }
    
    func dayEnd() -> Date {
        let startDate = calendar.dateInterval(of: .day, for: self)!.end
        return calendar.date(byAdding: .second, value: -1, to: startDate) ?? self
    }
    
    //count
    func addDays(i: Int) -> Date {
        calendar.date(byAdding: .day, value: i, to: self) ?? self
    }
    
    func addMonths(_ i: Int) -> Date {
        calendar.date(byAdding: .month, value: i, to: self) ?? self
    }
    
    func addWeeks(_ i: Int) -> Date {
        calendar.date(byAdding: .day, value: (i * 7), to: self) ?? self
    }
    
    //calculate
    func isSameMonth(_ date: Date) -> Bool {
        calendar.isDate(self, equalTo: date, toGranularity: .month)
    }
    
    func isSameWeek(_ date: Date) -> Bool {
        calendar.isDate(self, equalTo: date, toGranularity: .weekOfYear)
    }
    
    func day() -> Int {
        calendar.component(.day, from: self)
    }
    
    func month() -> Int {
        calendar.component(.month, from: self)
    }
    
    func weekday() -> Int {
        calendar.component(.weekday, from: self)
    }
    
    func weeknum() -> Int {
        calendar.component(.weekOfYear, from: self)
    }
    
    func year() -> Int {
        calendar.component(.year, from: self)
    }
    
}

func setDate(_ year: Int, _ month: Int, _ day: Int) -> Date {
    let dateComponents = DateComponents(calendar: calendar, year: year, month: month, day: day)
    return calendar.date(from: dateComponents) ?? Date()
}

func getMonthsAmount(from: Date, to: Date) -> Int {
    let from = from.monthStart()
    let to = to.monthEnd()
    let result = calendar.dateComponents([.month], from: from, to: to).month ?? 0
    if result < 0 {
        return 0
    } else {
        return result
    }
}
