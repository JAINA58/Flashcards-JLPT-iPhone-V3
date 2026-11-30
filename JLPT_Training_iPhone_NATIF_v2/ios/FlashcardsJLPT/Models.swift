import Foundation

struct VocabItem: Identifiable, Hashable { let id:String; let level:String; let word:String; let reading:String; let meaning:String; let kind:String }
struct KanjiItem: Identifiable, Hashable { let id:String; let level:String; let character:String; let reading:String; let meaning:String }
struct GrammarItem: Identifiable, Decodable, Hashable { var id:String { nom }; let nom:String; let niveau:String; let construction:String; let sens:String; let ex:String; let fr:String }
struct ConnectorItem: Identifiable, Hashable { var id:String { word }; let word:String; let level:String; let meaning:String; let explanation:String; let example:String; let french:String }
struct ReadingItem: Identifiable, Decodable, Hashable { let id:String; let niveau:String; let titre_jp:String; let titre_fr:String; let auteur:String; let annee_deces:Int; let genre:String; let resume_fr:String; let vocabulaire:[String]; let texte_url:String; let carte_url:String; let classement_url:String }
enum StudyMark:String { case new, review, known }
func toHiragana(_ text:String)->String { String(text.unicodeScalars.map { s in if (0x30A1...0x30F6).contains(s.value), let h=UnicodeScalar(s.value-0x60) { return Character(h) }; return Character(s) }) }
