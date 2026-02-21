require_relative "task.rb"
require 'colorize'

def welcomeMessage
  system("clear")
  
  puts "
  ██████╗ ██╗   ██╗██████╗ ██╗   ██╗   ██████╗ ██████╗ 
  ██╔══██╗██║   ██║██╔══██╗╚██╗ ██╔╝   ██╔══██╗██╔══██╗
  ██████╔╝██║   ██║██████╔╝ ╚████╔╝    ██████╔╝██████╔╝
  ██╔══██╗██║   ██║██╔══██╗  ╚██╔╝     ██╔═══╝ ██╔══██╗
  ██║  ██║╚██████╔╝██████╔╝   ██║      ██║     ██║  ██║
  ╚═╝  ╚═╝ ╚═════╝ ╚═════╝    ╚═╝      ╚═╝     ╚═╝  ╚═╝ ".red

  puts "                  --- Ruby Project ---".bold.blue
  puts "    " + "═" * 45
  
  if File.exist?("data/todo.json")
    list = JSON.parse(File.read("data/todo.json"))
    total = list.count
    faits = list.count { |t| t["state"] == true }
    puts "    📊 Progression : #{faits}/#{total} tâches terminées".italic
  end
  
  puts "    " + "═" * 45 + "\n\n"
end