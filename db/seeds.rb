# db/seeds.rb
puts "Seeding database..."

# -------------------------------
# 1️⃣ Cities
# -------------------------------
paris = City.create!(name: "Paris")
lyon = City.create!(name: "Lyon")
marseille = City.create!(name: "Marseille")
puts "Created cities"

# -------------------------------
# 2️⃣ Specialties
# -------------------------------
cardio = Specialty.create!(name: "Cardiology")
derma = Specialty.create!(name: "Dermatology")
pedi = Specialty.create!(name: "Pediatrics")
puts "Created specialties"

# -------------------------------
# 3️⃣ Doctors
# -------------------------------
doc1 = Doctor.create!(first_name: "Gregory", last_name: "House", zip_code: "75001", city: paris)
doc2 = Doctor.create!(first_name: "Meredith", last_name: "Grey", zip_code: "69001", city: lyon)
doc3 = Doctor.create!(first_name: "John", last_name: "Watson", zip_code: "13001", city: marseille)
puts "Created doctors"

# Assign specialties (Many-to-Many)
doc1.specialties << cardio
doc1.specialties << derma
doc2.specialties << pedi
doc3.specialties << cardio
puts "Assigned specialties to doctors"

# -------------------------------
# 4️⃣ Patients
# -------------------------------
pat1 = Patient.create!(first_name: "Alice", last_name: "Dupont", city: paris)
pat2 = Patient.create!(first_name: "Bob", last_name: "Martin", city: lyon)
pat3 = Patient.create!(first_name: "Charlie", last_name: "Durand", city: marseille)
puts "Created patients"

# -------------------------------
# 5️⃣ Appointments
# -------------------------------
Appointment.create!(date: DateTime.now + 1, doctor: doc1, patient: pat1, city: paris)
Appointment.create!(date: DateTime.now + 2, doctor: doc2, patient: pat2, city: lyon)
Appointment.create!(date: DateTime.now + 3, doctor: doc3, patient: pat3, city: marseille)
Appointment.create!(date: DateTime.now + 4, doctor: doc1, patient: pat3, city: paris)
puts "Created appointments"

# -------------------------------
# 6️⃣ Movies (optionnel)
# -------------------------------
Movie.create!(name: "Inception", year: 2010, genre: "Sci-Fi", synopsis: "A mind-bending thriller", director: "Christopher Nolan", allocine_rating: 4.5, my_rating: 5, already_seen: true)
Movie.create!(name: "The Matrix", year: 1999, genre: "Action", synopsis: "Reality is not what it seems", director: "Wachowski Sisters", allocine_rating: 4.7, my_rating: 5, already_seen: true)
puts "Created movies"

puts "✅ Seeding finished!"
