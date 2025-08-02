module MasterMind
  class CodeMaker
    def initialize(n , k)
      @possible_codes = n
      @possible_choice = k
    end

    def generate_seq
      @code_seq = Array.new(@possible_codes) { rand(0...@possible_choice) }
      return @code_seq
    end

    def test_guess?(guess)
      return @code_seq == guess
    end
  
    def view_seq
      return @code_seq.inspect
    end
  end
end