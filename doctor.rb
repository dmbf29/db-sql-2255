require 'sqlite3'
DB = SQLite3::Database.new("patients_doctors.sqlite")

class Doctor
  attr_accessor :id, :first_name, :last_name, :age, :specialty

  def initialize(attributes = {})
    @id         = attributes[:id] || attributes['id']
    @first_name = attributes[:first_name] || attributes['first_name']
    @last_name  = attributes[:last_name] || attributes['last_name']
    @age        = attributes[:age] || attributes['age']
    @specialty  = attributes[:specialty] || attributes['specialty']
  end

  def self.all
    DB.results_as_hash = true
    results = DB.execute('SELECT * FROM doctors;')
    results.map do |doctor_hash|
      # p doctor_hash
      p Doctor.new(doctor_hash)
    end
  end

  def self.find(id)
    DB.results_as_hash = true
    results = DB.execute('SELECT * FROM doctors WHERE id = ?', id).first
    Doctor.new(results)
  end

end

# p Doctor.all
p Doctor.find(5)

# @doctor_repository.all -> Doctor.all
# an array of doctor instances
