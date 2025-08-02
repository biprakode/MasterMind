require_relative 'board'

module MasterMind
  class CodeBreaker 
    def initialize(pegs , colors , board) 
      @board = board
      @num_pegs = pegs #(n)
      @num_guess = colors #(k)
      @all_candidates = generate_all_codes
      @select_candidates = @all_candidates.clone
      @guess_history = []
      @attempt = 0
      @first_guess = true
      @last_guess
    end

    def guess(feedback = nil)
      if @first_guess
        @last_guess = Array.new(@num_pegs) { |i| i < @num_pegs / 2 ? 1 : 2 }
        @first_guess = false
      else

        prune_candidates(@last_guess, feedback) if feedback
        @last_guess = if @select_candidates.length == 1 
                        @select_candidates[0]
                      else
                        minimax_guess(@all_candidates, @select_candidates)
                      end
      end

      @attempt += 1
      puts "Guess ##{@attempt}: #{@last_guess.inspect}"
      return @last_guess
    end

    def any_feedback(secret_code, guess_code)
      black = 0
      white = 0

      unmatched_secret = []
      unmatched_guess = []

      secret_code.each_with_index do |val, i|
        if val == guess_code[i]
          black += 1
        else
          unmatched_secret << val
          unmatched_guess << guess_code[i]
        end
      end

      unmatched_guess.each do |val|
        if unmatched_secret.include?(val)
          white += 1
          unmatched_secret.delete_at(unmatched_secret.index(val))
        end
      end

      { "black" => black, "white" => white }
    end


    def feedback_matching?(expect , code , guess) 
      return board.compute_feedback(expect) == feedback(code , guess)
    end

    def minimax_guess(all_codes , select_codes)
      best_guess = nil
      worst_feedback = 0
      min_max_ceil = Float::INFINITY

      all_codes.each do |possible_code|
        
        feedback_map = Hash.new(0)
        select_codes.each do |select_code|
          feedback_key = @board.compute_feedback(possible_code, select_code).to_a.sort.to_s #converting feedback hash to string
          feedback_map[feedback_key] += 1
        end
        
        worst_feedback =  feedback_map.values.max || 0 # max possibilities

        #applying minimax principle
        if worst_feedback < min_max_ceil
          min_max_ceil = worst_feedback
          best_guess = possible_code
        elsif worst_feedback == min_max_ceil
          #tieBreaker case
          #choose guess with higher preference to select_candidates
          if select_codes.include?(possible_code)
            # Only overwrite if best_guess is not already a select_candidate
            best_guess = possible_code unless select_codes.include?(best_guess)
          end
        end 
      end
      return best_guess
    end
      
    def prune_candidates(last_guess, actual_feedback)
      @select_candidates.select! do |candidate|
        any_feedback(candidate, last_guess) == actual_feedback
      end
      
    end

    def board_feedback(secret_code , guess_code)
      feedback = @board.compute_feedback(guess_code , secret_code)
      return feedback
    end

    def attempt_req
      return @attempt
    end

    private
    def generate_all_codes
      choices = (1...@num_guess).to_a
      codes = [] 
      codes = generate_codes_recursive(choices ,  [] , @num_pegs , codes) 
      return codes
    end
  
    def generate_codes_recursive(choices , current , remaining , codes)
      if (remaining == 0)
        codes << current.dup # insert all posible combinations
        return codes
      end

      choices.each do |color|
        current << color #take case
        generate_codes_recursive(choices , current , remaining - 1 , codes)
        current.pop # not take (back_track)
      end

      return codes
    end
  end
end