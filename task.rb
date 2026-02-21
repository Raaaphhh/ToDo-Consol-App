require 'json'

class Tasks
  attr_reader :nameTask, :stateTask

  def initialize(nameTask, stateTask)
    @nameTask = nameTask
    @stateTask = stateTask
  end

  def showTaskObject
    etat = @stateTask ? "[Fait]" : "[À faire]"
    puts "Tâche : #{@nameTask.strip.blue} | État : #{etat.green}"
  end

  def saveTaskInJson
    if File.exist?("data/todo.json")
      fichier = File.read("data/todo.json")
      listTask = JSON.parse(fichier)
    else 
      listTask = []
    end 

    newTask = { "name" => @nameTask, "state" => @stateTask }

    listTask << newTask

    File.open("data/todo.json", "w") do |f|
      f.write(JSON.pretty_generate(listTask))
    end
  end

  def self.deletedTaskCompleted
    if File.exist?("data/todo.json")
      fichier = File.read("data/todo.json")
      listTask = JSON.parse(fichier)
    else 
      listTask = []
    end 

    nbrTaskDeleted = listTask.count do |t|
      t["state"] == true
    end

    updatelistTask = listTask.reject do |t|
      t["state"] == true
    end


    newlistTaskToSave = JSON.pretty_generate(updatelistTask)
    File.open("data/todo.json", "w") do |f|
      f.write(newlistTaskToSave) 
    end
    return nbrTaskDeleted
  end

  def self.seeAllTasksToDo
    if File.exist?("data/todo.json")
      fichier = File.read("data/todo.json")
      listTask = JSON.parse(fichier)
    end 

    listTask.each do |t|
      etat = t["state"] ? "[Fait]".green : "[À faire]".red
      puts "• #{t["name"].blue} #{etat}"
    end
  end

  def self.getListTasksToDo
    if File.exist?("data/todo.json")
      fichier = File.read("data/todo.json")
      listTask = JSON.parse(fichier)
    end

    listTaskToDo = listTask.select do |t|
      t["state"] == false
    end

    return listTaskToDo.map do |t|
      t["name"]
    end
  end

  def self.editTaskLogic(nameTaskToEdit)
    if File.exist?("data/todo.json")
      fichier = File.read("data/todo.json")
      listTask = JSON.parse(fichier)
    end

    listTask.each do |t|
      if (nameTaskToEdit == t["name"])
          t["state"] = true
      end
    end
    
    newlistTaskToSave = JSON.pretty_generate(listTask)
    File.open("data/todo.json", "w") do |f|
      f.write(newlistTaskToSave) 
    end
  end

  def self.countTask
    if File.exist?("data/todo.json")
      listTask = JSON.parse(File.read("data/todo.json"))
      return listTask.count
    end
    0
  end

end