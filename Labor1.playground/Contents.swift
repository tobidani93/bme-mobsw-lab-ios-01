import Cocoa

class GameCharacter: NSObject {
    var name: String
    var level: Int
    
    var healthPoint = 100
    
    var isDead: Bool {
        return healthPoint <= 0
    }
    var power: Int {
        return level * 10
    }
    
    init?(name: String, level: Int) {
        if level < 0 || level >= 100 {
            return nil
        }
        
        self.name = name
        self.level = level
        
        super.init()
    }
}


class Hero: GameCharacter {
    enum WeaponType {
        case laserCannon
        case spoon
    }
    
    var weapon: WeaponType?
    
    override var power: Int {
        var extraPower = 0
        if let unwrappedWeapon = weapon {
            switch unwrappedWeapon {
            case .laserCannon:
              extraPower = 100
            case .spoon:
              extraPower = 1
            }
          }
          return super.power + extraPower
    }
}



let hero1 = GameCharacter(name: "Force Chainer", level: 0)

let hero2 = GameCharacter(name: "Wrap Binder", level: 3)

hero2?.level = 30

if let unwrappedHero = hero2 {
    unwrappedHero.level = 30
}


class Team {
    private var members = [GameCharacter]()
    
    func add(_ member: GameCharacter){
        members.append(member)
    }
    
    //func printMembers(){
    //    for member in members {
    //        print(member.name)
    //    }
    //}
    
    func printMembers() {
      members.forEach { print($0.name) }
    }
    
    func has(member: GameCharacter) -> Bool {
      return members.contains { $0 == member }
    }
}

let heroes = Team()

heroes.add(hero1!)
heroes.add(hero2!)

heroes.printMembers()

if heroes.has(member: hero1!) {
    print("[\(hero1?.name) a csapatban van!")
}

protocol Fightable {
    var isDead: Bool { get }
    var power: Int { get }
    var name: String { get }
    
    func takeDamage(from enemy: Fightable)
    func printHealth()
}

extension GameCharacter: Fightable {
    func takeDamage(from enemy: any Fightable) {
        print("\(name) took \(enemy.power) damages from \(enemy.name)")
        
        let attackRating = Double.random(in: 0...10) / 10
        healthPoint -= Int(Double(enemy.power) * attackRating)
    }
    
    func printHealth() {
        print("\(name): \(healthPoint) ❤️ \n")
    }
}

class Arena {
    var players: [Fightable]
    
    init(with players: [Fightable]) {
        self.players = players
    }
    
    func startBrawl() {
        while players.count > 1 {
            // Keverjük össze a tömb elemeit, hogy összecsapásonként más legyen az első és utolsó elem.
            players.shuffle()
            if let firstPlayer = players.first, let secondPlayer = players.last {
                // Az egyik játékos kapjon ütést a másiktól és írjuk ki az életét utána.
                firstPlayer.takeDamage(from: secondPlayer)
                firstPlayer.printHealth()

                // Ha az ütést kapott karakter meghalt, akkor töröljük a listából.
                if firstPlayer.isDead {
                   print("☠️ \(firstPlayer.name) died. ☠️")
                   players.removeFirst()
                }
            }
            
            Thread.sleep(forTimeInterval: 0.2)
        }

        // Ha már csak a győztes szerepel a játékosok között, akkor írjuk ki a nevét.
        if players.count == 1, let winner = players.first {
            print("👑 The winner is \(winner.name)! 👑")
        }
    }
}

//let player1: Fightable = GameCharacter(name: "Béla", level: 1)!
//let player2: Fightable = GameCharacter(name: "Pista", level: 1)!
//let player3: Fightable = GameCharacter(name: "JózsiBá", level: 1)!
//let pub = Arena(with: [player1, player2, player3] as [Fightable])
//pub.startBrawl()

class Monster: Fightable {
    var name: String
    var headCount: Int
    
    var power: Int {
        return headCount * 20
    }
    
    init (name: String, headCount: Int){
        self.name = name
        self.headCount = headCount
    }
    
    var isDead: Bool {
        return headCount <= 0
    }
    
    func takeDamage(from enemy: any Fightable) {
        print("\(name) took \(enemy.power) damages from \(enemy.name)")

        let chance = Int.random(in: 0...1)
        if chance == 1 {
            headCount -= 1
            print("Failed parry \(name) head loss. Head count: \(headCount)")
        } else {
            print("\(name) parrying, no head loss.")
        }
    }
    
    func printHealth() {
        print("\(name) head count: \(headCount)")
    }
}

let player1: Fightable = Hero(name: "Thrall", level: 55)!
let player2: Fightable = Monster(name: "Grommash", headCount: 5)

let ogrimmar = Arena(with: [player1, player2])

ogrimmar.startBrawl()
