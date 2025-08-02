require_relative 'codeBreaker'
require_relative 'humanBreaker'
require_relative 'CodeMaker'
require_relative 'board'

module MasterMind   
  class Game 
    def initialize(num , guess)
      @board = Board.new()
      @num = num
      @guess = guess
      @codeBreaker = CodeBreaker.new(num , guess , @board)
      @codeMaker = CodeMaker.new(num , guess)
      @humanBreaker = HumanBreaker.new(num , guess , @board)
      @guessed = false

      puts "Started guessing!"
    end

    def playHuman
      @board.set_code(@codeMaker.generate_seq)
      i = 0
      guess = []
      12.times do |_|
        guess = @humanBreaker.guess
        i+=1
        if(@codeMaker.test_guess?(guess))
          @guessed = true
          break
        end
      end
      if @guessed
          puts "Guessed #{@board.print_feedback(guess)} succesfully in #{i} attempts"
        else
          puts "CodeMaker wins. Correct sequence was #{@codeMaker.view_seq}"
        end
      @guessed=false
    end

    def playAI
      @board.set_code(@codeMaker.generate_seq)
      guess = @codeBreaker.guess()
      11.times do |i|
        guess = @codeBreaker.guess(@board.compute_feedback(guess))
        if(@codeMaker.test_guess?(guess))
          @guessed = true
          break
        end
      end
      if @guessed
          puts "Guessed #{@board.print_feedback(guess)} succesfully in #{@codeBreaker.attempt_req} attempts"
        else
          puts "CodeMaker wins. Correct sequence was #{@codeMaker.view_seq}"
        end
      @guessed=false
    end
  end
end