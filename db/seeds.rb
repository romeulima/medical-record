# Clean database
puts "Cleaning database..."
Event.destroy_all
Episode.destroy_all
Patient.destroy_all

puts "Creating patients..."

# Patient 1
patient1 = Patient.create!(
  first_name: "John",
  last_name: "Doe",
  document: "12345678900",
  birth_date: Date.new(1985, 5, 15),
  phone: "(11) 98765-4321"
)

# Patient 2
patient2 = Patient.create!(
  first_name: "Maria",
  last_name: "Silva",
  document: "98765432100",
  birth_date: Date.new(1992, 8, 22),
  phone: "(11) 91234-5678"
)

# Patient 3
patient3 = Patient.create!(
  first_name: "Carlos",
  last_name: "Santos",
  document: "45678912300",
  birth_date: Date.new(1978, 3, 10),
  phone: "(11) 99876-5432"
)

puts "Creating episodes..."

# Episode 1 - Active, Orange (John Doe)
episode1 = Episode.create!(
  patient: patient1,
  chief_complaint: "Severe abdominal pain for 6 hours, nausea and vomiting",
  triage_level: :orange,
  unit: "Adult Emergency Room",
  admitted_at: 4.hours.ago,
  status: :awaiting_exam
)

# Events for Episode 1
Event.create!(
  episode: episode1,
  kind: :triage,
  description: "BP: 140/90 mmHg, HR: 88 bpm, Temp: 36.8°C, SpO2: 98%\nPatient presents with severe abdominal pain in the right lower quadrant. Pain started 6 hours ago and has been progressively worsening. Patient reports nausea and has vomited twice. Classified as Orange (very urgent).",
  performed_by: "Nurse Jane Smith - COREN 123456",
  performed_at: 4.hours.ago
)

Event.create!(
  episode: episode1,
  kind: :medical_consultation,
  description: "Patient examined. Abdomen: tender in right iliac fossa, positive Blumberg's sign, positive psoas sign. Suspected acute appendicitis. Plan: Complete blood count, abdominal ultrasound, surgical consultation.",
  performed_by: "Dr. Robert Johnson - Medical License 98765",
  performed_at: 3.5.hours.ago
)

Event.create!(
  episode: episode1,
  kind: :exam_request,
  description: "Requested:\n- Complete Blood Count (CBC)\n- Abdominal Ultrasound\n- Basic Metabolic Panel",
  performed_by: "Dr. Robert Johnson - Medical License 98765",
  performed_at: 3.hours.ago
)

Event.create!(
  episode: episode1,
  kind: :exam_result,
  description: "CBC Results:\n- WBC: 15,000/mm³ (elevated) with left shift\n- Hemoglobin: 14.2 g/dL\n- Platelets: 280,000/mm³\n\nUltrasound: Enlarged appendix (9mm diameter) with signs of inflammation. Free fluid in pelvis. Findings consistent with acute appendicitis.",
  performed_by: "Lab - Central Laboratory",
  performed_at: 1.hour.ago
)

# Episode 2 - Active, Red (Maria Silva)
episode2 = Episode.create!(
  patient: patient2,
  chief_complaint: "Chest pain radiating to left arm, shortness of breath",
  triage_level: :red,
  unit: "Adult Emergency Room",
  admitted_at: 2.hours.ago,
  status: :in_care
)

Event.create!(
  episode: episode2,
  kind: :triage,
  description: "BP: 160/100 mmHg, HR: 110 bpm, Temp: 36.5°C, SpO2: 94%\nPatient reports acute onset chest pain 30 minutes ago, described as crushing pressure, radiating to left arm. Associated with shortness of breath and diaphoresis. IMMEDIATE ATTENTION - Classified as RED (Emergency).",
  performed_by: "Nurse Michael Brown - COREN 654321",
  performed_at: 2.hours.ago
)

Event.create!(
  episode: episode2,
  kind: :medical_consultation,
  description: "ACUTE CORONARY SYNDROME PROTOCOL ACTIVATED\nPatient in acute distress. ECG shows ST-segment elevation in leads V1-V4. Suspected STEMI (ST-Elevation Myocardial Infarction).\nImmediate management: Aspirin 300mg, Clopidogrel 600mg, IV access established, continuous cardiac monitoring, O2 supplementation.\nCardiology team notified. Preparing for emergency catheterization.",
  performed_by: "Dr. Patricia Lee - Medical License 45678",
  performed_at: 1.5.hours.ago
)

# Episode 3 - Active, Yellow (Carlos Santos)
episode3 = Episode.create!(
  patient: patient3,
  chief_complaint: "High fever for 3 days, persistent dry cough",
  triage_level: :yellow,
  unit: "Adult Emergency Room",
  admitted_at: 6.hours.ago,
  status: :awaiting_triage
)

Event.create!(
  episode: episode3,
  kind: :triage,
  description: "BP: 120/80 mmHg, HR: 92 bpm, Temp: 39.2°C, SpO2: 96%\nPatient reports fever up to 39.5°C for the past 3 days, not responding well to antipyretics. Persistent dry cough, mild dyspnea. No chest pain. Classified as Yellow (urgent).",
  performed_by: "Nurse Sarah Wilson - COREN 789012",
  performed_at: 6.hours.ago
)

# Episode 4 - Discharged (to show completed episode)
episode4 = Episode.create!(
  patient: patient1,
  chief_complaint: "Minor laceration on left hand",
  triage_level: :green,
  unit: "Adult Emergency Room",
  admitted_at: 2.days.ago,
  status: :discharged
)

Event.create!(
  episode: episode4,
  kind: :triage,
  description: "BP: 125/78 mmHg, HR: 72 bpm, Temp: 36.6°C\nPatient with 3cm laceration on dorsal aspect of left hand from kitchen accident. Wound is clean, minimal bleeding controlled with direct pressure. Classified as Green (less urgent).",
  performed_by: "Nurse Tom Anderson - COREN 345678",
  performed_at: 2.days.ago
)

Event.create!(
  episode: episode4,
  kind: :medical_consultation,
  description: "Wound examined. Clean laceration, no tendon or nerve involvement. Good perfusion distally. Plan: Local anesthesia, irrigation, suturing.",
  performed_by: "Dr. Emily Chen - Medical License 23456",
  performed_at: 2.days.ago - 3.hours
)

Event.create!(
  episode: episode4,
  kind: :evolution,
  description: "Wound sutured with 5 interrupted nylon sutures. Tetanus prophylaxis administered. Wound care instructions provided. Patient tolerated procedure well.",
  performed_by: "Dr. Emily Chen - Medical License 23456",
  performed_at: 2.days.ago - 2.5.hours
)

Event.create!(
  episode: episode4,
  kind: :discharge,
  description: "Patient discharged home in good condition. Prescriptions: Cephalexin 500mg QID for 7 days, Ibuprofen 400mg PRN for pain.\nInstructions: Keep wound clean and dry, return in 10 days for suture removal, return immediately if signs of infection (redness, swelling, fever).\nFollow-up scheduled with primary care physician in 2 weeks.",
  performed_by: "Dr. Emily Chen - Medical License 23456",
  performed_at: 2.days.ago - 2.hours
)

puts "\n" + "="*60
puts "✅ Database seeded successfully!"
puts "="*60
puts "\nCreated:"
puts "  - #{Patient.count} patients"
puts "  - #{Episode.count} episodes (#{Episode.active.count} active, #{Episode.discharged.count} discharged)"
puts "  - #{Event.count} events"
puts "\nActive Episodes by Triage Level:"
puts "  - Red: #{Episode.active.red.count}"
puts "  - Orange: #{Episode.active.orange.count}"
puts "  - Yellow: #{Episode.active.yellow.count}"
puts "  - Green: #{Episode.active.green.count}"
puts "  - Blue: #{Episode.active.blue.count}"
puts "\nYou can now access: http://localhost:3000"
puts "="*60
