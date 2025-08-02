module MasterMind 
  class Board
    def initialize(total_guess=12) 
      @@code_seq
      @guess_db = []
    end

    def set_code(seq)
      @@code_seq = seq
    end

    def compute_feedback(guess_seq , true_seq = @@code_seq) 
      feedback = {"white"=>0 , "black"=>0}
      true_seq_unused = []
      guess_unused = []
      #counting blacks
      true_seq.each_with_index do |s , i|
        if guess_seq[i] == s
          feedback["black"] += 1
        else 
          true_seq_unused << s
          guess_unused << guess_seq[i]
        end
      end
      #counting whites
      color_counts = Hash.new(0)
      true_seq_unused.each { |color| color_counts[color] += 1 }
      guess_unused.each do |color|
        if color_counts[color] > 0
          feedback["white"] += 1
          color_counts[color] -= 1
        end
      end
      return feedback
    end

    def test_guess(guess_seq)
      return @@code_seq == guess_seq
    end

    def print_feedback(guess)
      feedback = compute_feedback(guess)
      puts "Feedback: Black: #{feedback['black']}, White: #{feedback['white']}"
    end
  end
end