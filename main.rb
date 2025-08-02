require_relative 'game'

include MasterMind

puts "Welcome to MasterMind!"

begin
  print "Enter the number of pegs (n): "
  n = gets.chomp.to_i
  puts "Number of pegs must be a positive integer." if n <= 0
end until n > 0

begin
  print "Enter the number of colors (k): "
  k = gets.chomp.to_i
  puts "Number of colors must be a positive integer." if k <= 0
end until k > 0

game = Game.new(n,k)
#game.playHuman
puts "\nKnuth's MiniMax\n"
game.playAI

