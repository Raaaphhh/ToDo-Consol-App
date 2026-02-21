require_relative 'welcomeMessage.rb'
require_relative 'task.rb'
require 'json'
require 'tty-prompt'
require 'colorize'

def afficheMenu()
    welcomeMessage()

    prompt = TTY::Prompt.new
    choice = ["Afficher les tâches", "Ajouter une tâche", "Valider une tâche", "Quitter"]
    answer = prompt.select("Que voulez-vous faire ?", choice)

    if (answer == "Afficher les tâches")
        seeMyTask()
    elsif (answer == "Ajouter une tâche")
        addTask()
    elsif (answer == "Valider une tâche")
        editTask()
    else
        quitterApp()
    end
end

def seeMyTask()
    loop do
        puts "\n"
        puts "Voici toutes vos taches a faire : "
        Tasks.seeAllTasksToDo
        puts "\n"
        prompt = TTY::Prompt.new
        choice = ["Revenir au menu", "Supprimer les taches faites", "Quitter l'app"]
        answer = prompt.select("",choice)
        if answer == "Revenir au menu"
            system("clear")
            afficheMenu()
        elsif answer == "Supprimer les taches faites"
            nbrTaskDeleted = Tasks.deletedTaskCompleted()
            puts "#{nbrTaskDeleted}".green.bold +  " taches supprimées"
            sleep 2
            system("clear")
            afficheMenu()
        else
            quitterApp()
        end
    end 
end

def addTask()
    loop do
        puts "\n"
        print "Décrit ta tâche : ".blue
        taskName = gets.chomp

        task = Tasks.new(taskName, false)
        task.saveTaskInJson

        puts "\n"
        task.showTaskObject
        puts "\n"
        puts "est bien enregistrée !".bold.green
        
        print "\nAjouter une autre tache ? (oui/non) : "
        answer = gets.chomp
        
        if answer == "oui"
            8.times { print "\e[A\e[K" }
        else
            system("clear")
            afficheMenu() 
            break
        end
    end 
end

def editTask()
    loop do
        1.times { print "\e[A\e[K" }
        listTask = Tasks.getListTasksToDo
        prompt = TTY::Prompt.new
        answer = prompt.select("Quels taches voulez vous modifier ?", listTask)
        Tasks.editTaskLogic(answer)
        puts "\n"
        puts "Tache Validé !!!".green.bold
        sleep 0.5
        puts "\n"
        print "Validé une autre tache ? (oui/non)"
        answer2 = gets.chomp
        if answer2 == "non"
            system("clear")
            afficheMenu() 
            break
        end
        4.times { print "\e[A\e[K" }
    end

end 

def quitterApp()
    puts "\n"
    puts "A bientôt !"
    sleep 1.5
    # Mettre le logo de l'app
    exit
end

afficheMenu()