import Foundation
import SwiftUI

@MainActor final class JLPTStore: ObservableObject {
    @Published var vocab:[VocabItem]=[]; @Published var kanji:[KanjiItem]=[]; @Published var grammar:[GrammarItem]=[]; @Published var connectors:[ConnectorItem]=[]; @Published var readings:[ReadingItem]=[]
    @Published var level="N5"; @Published var filter="Tous"; @Published var index=0; @Published var revealed=false
    @Published var kanjiLevel="Tous"; @Published var search=""; @Published var vocabSearch=""
    @Published var quizQuestion:VocabItem?; @Published var quizOptions:[String]=[]; @Published var quizAnswer:String?; @Published var quizScore=0; @Published var quizCount=0
    @Published var examMode="JP → FR"; @Published var examQuestion:VocabItem?; @Published var examOptions:[String]=[]; @Published var examAnswer:String?; @Published var examScore=0; @Published var examCount=0
    @Published var verbQuestion="たべる"; @Published var verbAnswer:String?; @Published var verbScore=0; @Published var verbCount=0
    private var marks:[String:String]=UserDefaults.standard.dictionary(forKey:"jlpt.marks.v3") as? [String:String] ?? [:]
    init(){ load() }
    private func data(_ name:String)throws->Data { guard let u=Bundle.main.url(forResource:name,withExtension:"json") else { throw NSError(domain:"JLPT",code:1,userInfo:[NSLocalizedDescriptionKey:"Ressource \(name).json manquante"]) }; return try Data(contentsOf:u) }
    private func load(){ do {
        let v=try JSONSerialization.jsonObject(with:data("vocabulaire")) as? [String:[[String]]] ?? [:]
        for (l,rows) in v { for r in rows where r.count>=3 { vocab.append(.init(id:"\(l)-\(r[0])-\(r[1])",level:l,word:r[0],reading:toHiragana(r[1]),meaning:r[2],kind:r.count>3 ? r[3]:"")) } }
        let k=try JSONSerialization.jsonObject(with:data("kanji")) as? [String:[[String]]] ?? [:]
        for (l,rows) in k { for r in rows where r.count>=3 { kanji.append(.init(id:"\(l)-\(r[0])",level:l,character:r[0],reading:toHiragana(r[1]),meaning:r[2])) } }
        grammar=try JSONDecoder().decode([GrammarItem].self,from:data("conjugaisons"))
        let cr=try JSONSerialization.jsonObject(with:data("connecteurs")) as? [[String]] ?? []
        connectors=cr.compactMap{r in guard r.count>=6 else{return nil};return .init(word:r[0],level:r[1],meaning:r[2],explanation:r[3],example:r[4],french:r[5])}
        readings=try JSONDecoder().decode([ReadingItem].self,from:data("lectures"))
    } catch { print("JLPT data error: \(error)") } }
    var deck:[VocabItem]{ vocab.filter{($0.level==level || level=="Tous") && (filter=="Tous" || mark(for:$0).rawValue==filter)} }
    var current:VocabItem?{ deck.isEmpty ? nil : deck[min(index,deck.count-1)] }
    var filteredVocab:[VocabItem]{ vocab.filter{($0.level==level || level=="Tous") && (vocabSearch.isEmpty || ($0.word+$0.reading+$0.meaning).localizedCaseInsensitiveContains(vocabSearch))}.sorted{$0.level == $1.level ? $0.word < $1.word : $0.level < $1.level} }
    var filteredKanji:[KanjiItem]{kanji.filter{(kanjiLevel=="Tous" || $0.level==kanjiLevel) && (search.isEmpty || ($0.character+$0.reading+$0.meaning).localizedCaseInsensitiveContains(search))}}
    var filteredGrammar:[GrammarItem]{grammar.filter{$0.niveau==level || level=="Tous"}}
    var filteredConnectors:[ConnectorItem]{connectors.filter{$0.level==level || level=="Tous"}}
    var filteredReadings:[ReadingItem]{readings.filter{$0.niveau==level || level=="Tous"}}
    func mark(for item:VocabItem)->StudyMark{StudyMark(rawValue:marks[item.id] ?? "new") ?? .new}
    func setMark(_ m:StudyMark){guard let c=current else{return};marks[c.id]=m.rawValue;UserDefaults.standard.set(marks,forKey:"jlpt.marks.v3");next()}
    func next(){guard !deck.isEmpty else{return};index=(index+1)%deck.count;revealed=false}
    func previous(){guard !deck.isEmpty else{return};index=(index-1+deck.count)%deck.count;revealed=false}
    func reset(){index=0;revealed=false}
    func counts(_ l:String)->(known:Int,review:Int,total:Int){let a=vocab.filter{$0.level==l};return(a.filter{mark(for:$0) == .known}.count,a.filter{mark(for:$0) == .review}.count,a.count)}
    func startQuiz(){guard let q=(vocab.filter{$0.level==level || level=="Tous"}.shuffled().first)else{return};quizQuestion=q;quizOptions=([q.meaning]+vocab.filter{$0.id != q.id}.shuffled().prefix(3).map{$0.meaning}).shuffled();quizAnswer=nil}
    func answerQuiz(_ a:String){guard quizAnswer==nil,let q=quizQuestion else{return};quizAnswer=a;quizCount+=1;if a==q.meaning{quizScore+=1}}
    func startExam(){let pool=vocab.filter{$0.level==level || level=="Tous"}.shuffled();guard let q=pool.first else{return};examQuestion=q;let correct:String;switch examMode{case "FR → JP":correct=q.word;case "Kanji → kana":correct=q.reading;case "Kana → kanji":correct=q.word;default:correct=q.meaning};let wrong=pool.filter{$0.id != q.id}.prefix(3).map{v -> String in switch examMode{case "FR → JP":return v.word;case "Kanji → kana":return v.reading;case "Kana → kanji":return v.word;default:return v.meaning}};examOptions=([correct]+wrong).shuffled();examAnswer=nil}
    func answerExam(_ a:String){guard examAnswer==nil,let q=examQuestion else{return};let correct=examMode=="FR → JP" || examMode=="Kana → kanji" ? q.word : examMode=="Kanji → kana" ? q.reading : q.meaning;examAnswer=a;examCount+=1;if a==correct{examScore+=1}}
    func startVerb(){verbQuestion=["たべる","かえる","みる","はしる","おきる","はいる","ねる","のむ","あける","およぐ","はなす","まつ","かく"].randomElement() ?? "たべる";verbAnswer=nil}
    func answerVerb(_ answer:String){guard verbAnswer==nil else{return};verbAnswer=answer;if (answer=="Godan") == ["かえる","はしる","はいる","かう","のむ","かく","およぐ","はなす","まつ"].contains(verbQuestion){verbScore+=1};verbCount+=1}
}
