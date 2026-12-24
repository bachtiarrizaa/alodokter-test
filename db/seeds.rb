# Fictional doctors. Safe to run more than once.
[
  [ "Dr. Maya Example", "General Practice" ],
  [ "Dr. Raka Sample", "General Practice" ],
  [ "Dr. Lina Demo", "Cardiology" ],
  [ "Dr. Bima Test", "Dermatology" ],
  [ "Dr. Sari Placeholder", "Dermatology" ],
  [ "Dr. Tono Mock", "Pediatrics" ]
].each do |name, specialty|
  Doctor.find_or_create_by!(name: name, specialty: specialty)
end
