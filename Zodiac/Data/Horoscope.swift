import UIKit

struct Horoscope {
    let id: String
    let name: String
    let date: String
    
    func getImage() -> UIImage {
        return UIImage(named: "horoscope-icons/\(id)-icon")!
    }
    
    static private let List: [Horoscope] = [
        Horoscope(id: "aries", name: "Aries", date: "21 March - 19 April"),
        Horoscope(id: "taurus", name: "Taurus", date: "20 April - 20 May"),
        Horoscope(id: "gemini", name: "Gemini", date: "21 May - 20 June"),
        Horoscope(id: "cancer", name: "Cancer", date: "21 June - 22 July"),
        Horoscope(id: "leo", name: "Leo", date: "23 July - 22 August"),
        Horoscope(id: "virgo", name: "Virgo", date: "23 August - 22 September"),
        Horoscope(id: "libra", name: "Libra", date: "23 September - 22 October"),
        Horoscope(id: "scorpio", name: "Scorpio", date: "23 October - 21 November"),
        Horoscope(id: "sagittarius", name: "Sagittarius", date: "22 November - 21 December"),
        Horoscope(id: "capricorn", name: "Capricorn", date: "22 December - 19 January"),
        Horoscope(id: "aquarius", name: "Aquarius", date: "20 January - 18 February"),
        Horoscope(id: "pisces", name: "Pisces", date: "19 February - 20 March"),
        
    ]
    static func getAll() -> [Horoscope] {
        return List
    }
}
