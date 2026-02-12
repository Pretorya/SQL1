# Doctor Appointment App 🏥

This project is a Ruby on Rails application used to manage doctors, patients, specialties, cities and appointments with proper database relationships.

---

## 📦 Models

### Doctor
Attributes:
- first_name : string  
- last_name : string  
- zip_code : string  
- city_id : integer  

Associations:
- has_many :appointments  
- has_many :patients, through: :appointments  
- has_many :doctor_specialties  
- has_many :specialties, through: :doctor_specialties  
- belongs_to :city  

---

### Patient
Attributes:
- first_name : string  
- last_name : string  
- city_id : integer  

Associations:
- has_many :appointments  
- has_many :doctors, through: :appointments  
- belongs_to :city  

---

### Appointment
Attributes:
- date : datetime  
- doctor_id : integer  
- patient_id : integer  
- city_id : integer  

Associations:
- belongs_to :doctor  
- belongs_to :patient  
- belongs_to :city  

---

### Specialty
Attributes:
- name : string  

Associations:
- has_many :doctor_specialties  
- has_many :doctors, through: :doctor_specialties  

---

### DoctorSpecialty (Join Table)
Attributes:
- doctor_id : integer  
- specialty_id : integer  

Associations:
- belongs_to :doctor  
- belongs_to :specialty  

---

### City
Attributes:
- name : string  

Associations:
- has_many :doctors  
- has_many :patients  
- has_many :appointments  

---

## 🔗 Relationships

- A doctor can have many patients through appointments  
- A patient can have many doctors through appointments  
- A doctor can have many specialties  
- A specialty can belong to many doctors  

Many-to-many relationships:
- Doctor ↔ Specialty (via doctor_specialties)  
- Doctor ↔ Patient (via appointments)  

---

## 🌱 Seeds (db/seeds.rb)

The seed file creates:
- cities  
- doctors  
- patients  
- specialties  
- appointments  
- and links them together  

Example data:
- Paris, Lyon, Marseille  
- Dr House, Dr Strange, Dr Who  
- Cardiology, Dermatology, Pediatrics  
- Random appointment dates  

Run the seed:
