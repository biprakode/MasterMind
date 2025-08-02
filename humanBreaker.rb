module MasterMind 
  class HumanBreaker
    def initialize(pegs , colors , board)
      @board = board
      @num_pegs = pegs #(n)
      @num_guess = colors #(k)
    end

    def guess()
      user_guess = user_choice
      feedback = @board.print_feedback(user_guess)
      return user_guess
    end

    def user_choice
      puts "Enter your guess of #{@num_pegs} colors as numbers (choose from 0 to #{@num_guess-1}), separated by spaces:"
      input = gets.chomp
      guess = input.split.map(&:to_i)
      if guess.length != @num_pegs || !guess.all? { |num| num.between?(0, @num_guess-1) }
      puts "Invalid input. Please enter exactly #{@num_pegs} numbers between 0 and #{@num_guess-1}."
      return user_choice
      end
      guess
    end
  end
end