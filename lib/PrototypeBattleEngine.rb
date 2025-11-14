# frozen_string_literal: true

require_relative "PrototypeBattleEngine/version"

module PrototypeBattleEngine
  class Player
    attr_accessor :existence
    attr_accessor :name

    def initialize(name, existence)
        @name = name
        @existence = existence
    end
  end

  class Card
    attr_accessor :damage
    attr_accessor :name
    def initialize(name, damage)
        @name = name
        @damage = damage
    end
  end

  class DrawPhase
    def initialize(hand)
        @hand = hand
    end
    def draw
        if @hand.length >= 5
            puts ("Already at max cards")
        else
            @newCard = Card.new("newDummy", 5)
            @hand.push(@newCard)
            puts ("Successfully drawn card")
        end
    end
  end

  class PlayPhase
    def initialize(cardsInPlay1, cardsInPlay2)
        @cardsInPlay1 = cardsInPlay1
        @cardsInPlay2 = cardsInPlay2
        puts ("these cards are currently in play:")
        puts ("player 1: ")
        puts @cardsInPlay1
        puts ("player 2: ")
        puts @cardsInPlay2
    end
    def addNewCard(cardsInPlay, newCard)
    @cardsInPlay = cardsInPlay
    @cardsInPlay.push(newCard)
    puts ("These are now your cards in play:")
    for element in @cardsInPlay do
      print element.name
    end
    print ("\n")
    end
  end

  class AttackPhase
    def battle(entity, damager)
        @oldExistence = entity.existence
        @newExistence = @oldExistence - damager.damage
        entity.existence = @newExistence
        puts ("#{entity.name} has taken #{damager.damage} damage")
        puts ("#{entity.name} now has #{@newExistence} existence")
    end
  end

  class EndPhase
    def initialize(cardsInPlay1, cardsInPlay2)
    puts ("end of turn")
    puts ("time for the other player to go")
    end
  end

  class Battle
    @player1 = Player.new("The guy who rules", 5)
    @player2 = Player.new("The guy who dies", 5)
    @hand1 = [Card.new("Dummy1", 5),Card.new("Dummy2", 5),Card.new("Dummy3", 5),Card.new("Dummy4", 5)]
    @hand2 = [Card.new("Dummy6", 5),Card.new("Dummy7", 5),Card.new("Dummy8", 5),Card.new("Dummy9", 5)]
    @player1CardsInPlay = Array.new
    @player2CardsInPlay = Array.new

    puts ("Start of battle")
    puts ("#{@player1.name}, It's your turn")
    puts ("DRAW PHASE")
    @draw = DrawPhase.new(@hand1)
    @draw.draw
    sleep(2)
    puts ("PLAY PHASE")
    @play = PlayPhase.new(@player1CardsInPlay, @player2CardsInPlay)
    print ("this is your hand: ")
    for element in @hand1 do
      print element.name
      print (" ")
    end
    print ("\n")
    puts ("choose a card to play (1-#{@hand1.length})")
    @playedCard = $stdin.readline()
    @play.addNewCard(@player1CardsInPlay, @hand1[eval(@playedCard) - 1])
    sleep(2)
    puts ("ATTACK PHASE")
    @attack = AttackPhase.new()
    puts ("with which card do you want to attack? (1-#{@player1CardsInPlay.length})")
    @attacker = $stdin.readline()
    sleep(2)
    @attack.battle(@player2, @player1CardsInPlay[eval(@attacker) - 1])
    if @player2.existence <= 0
        puts "#{@player1.name} wins!"
        sleep(5)
        exit
        end
    end
end
