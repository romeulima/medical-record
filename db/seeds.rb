# Limpar banco de dados
puts "Limpando banco de dados..."
Event.destroy_all
Episode.destroy_all
Patient.destroy_all

puts "Criando pacientes..."

# Paciente 1
paciente1 = Patient.create!(
  first_name: "João",
  last_name: "Silva",
  document: "12345678900",
  birth_date: Date.new(1985, 5, 15),
  phone: "(11) 98765-4321"
)

# Paciente 2
paciente2 = Patient.create!(
  first_name: "Maria",
  last_name: "Santos",
  document: "98765432100",
  birth_date: Date.new(1992, 8, 22),
  phone: "(11) 91234-5678"
)

# Paciente 3
paciente3 = Patient.create!(
  first_name: "Carlos",
  last_name: "Oliveira",
  document: "45678912300",
  birth_date: Date.new(1978, 3, 10),
  phone: "(11) 99876-5432"
)

puts "Criando episódios..."

# Episódio 1 - Ativo, Laranja (João Silva)
episodio1 = Episode.create!(
  patient: paciente1,
  chief_complaint: "Dor abdominal intensa há 6 horas, náuseas e vômitos",
  triage_level: :orange,
  unit: "Pronto-Socorro Adulto",
  admitted_at: 4.hours.ago,
  status: :awaiting_exam
)

# Eventos do Episódio 1
Event.create!(
  episode: episodio1,
  kind: :triage,
  description: "PA: 140/90 mmHg, FC: 88 bpm, Tax: 36.8°C, SatO2: 98%\nPaciente apresenta dor abdominal intensa em fossa ilíaca direita. Dor iniciou há 6 horas e vem piorando progressivamente. Paciente relata náuseas e vomitou duas vezes. Classificado como Laranja (muito urgente).",
  performed_by: "Enf. Ana Paula Costa - COREN 123456",
  performed_at: 4.hours.ago
)

Event.create!(
  episode: episodio1,
  kind: :medical_consultation,
  description: "Paciente examinado. Abdome: doloroso à palpação em fossa ilíaca direita, sinal de Blumberg positivo, sinal do psoas positivo. Suspeita de apendicite aguda. Conduta: hemograma completo, ultrassonografia de abdome, avaliação cirúrgica.",
  performed_by: "Dr. Roberto Ferreira - CRM 98765",
  performed_at: 3.5.hours.ago
)

Event.create!(
  episode: episodio1,
  kind: :exam_request,
  description: "Solicitados:\n- Hemograma completo\n- Ultrassonografia de abdome\n- Eletrólitos séricos",
  performed_by: "Dr. Roberto Ferreira - CRM 98765",
  performed_at: 3.hours.ago
)

Event.create!(
  episode: episodio1,
  kind: :exam_result,
  description: "Resultado do Hemograma:\n- Leucócitos: 15.000/mm³ (elevado) com desvio à esquerda\n- Hemoglobina: 14.2 g/dL\n- Plaquetas: 280.000/mm³\n\nUltrassonografia: Apêndice aumentado (9mm de diâmetro) com sinais de inflamação. Líquido livre em pelve. Achados compatíveis com apendicite aguda.",
  performed_by: "Lab - Laboratório Central",
  performed_at: 1.hour.ago
)

# Episódio 2 - Ativo, Vermelho (Maria Santos)
episodio2 = Episode.create!(
  patient: paciente2,
  chief_complaint: "Dor torácica irradiando para braço esquerdo, falta de ar",
  triage_level: :red,
  unit: "Pronto-Socorro Adulto",
  admitted_at: 2.hours.ago,
  status: :in_care
)

Event.create!(
  episode: episodio2,
  kind: :triage,
  description: "PA: 160/100 mmHg, FC: 110 bpm, Tax: 36.5°C, SatO2: 94%\nPaciente relata início agudo de dor torácica há 30 minutos, descrita como pressão opressiva, irradiando para braço esquerdo. Associada a falta de ar e sudorese intensa. ATENÇÃO IMEDIATA - Classificado como VERMELHO (Emergência).",
  performed_by: "Enf. Miguel Almeida - COREN 654321",
  performed_at: 2.hours.ago
)

Event.create!(
  episode: episodio2,
  kind: :medical_consultation,
  description: "PROTOCOLO DE SÍNDROME CORONARIANA AGUDA ATIVADO\nPaciente em sofrimento agudo. ECG mostra elevação do segmento ST em derivações V1-V4. Suspeita de IAM com Supra de ST.\nConduta imediata: AAS 300mg, Clopidogrel 600mg, acesso venoso estabelecido, monitorização cardíaca contínua, suplementação de O2.\nEquipe de cardiologia notificada. Preparando para cateterismo de emergência.",
  performed_by: "Dra. Patrícia Lima - CRM 45678",
  performed_at: 1.5.hours.ago
)

# Episódio 3 - Ativo, Amarelo (Carlos Oliveira)
episodio3 = Episode.create!(
  patient: paciente3,
  chief_complaint: "Febre alta há 3 dias, tosse seca persistente",
  triage_level: :yellow,
  unit: "Pronto-Socorro Adulto",
  admitted_at: 6.hours.ago,
  status: :in_care
)

Event.create!(
  episode: episodio3,
  kind: :triage,
  description: "PA: 120/80 mmHg, FC: 92 bpm, Tax: 39.2°C, SatO2: 96%\nPaciente relata febre até 39.5°C nos últimos 3 dias, sem boa resposta a antitérmicos. Tosse seca persistente, leve dispneia. Sem dor torácica. Classificado como Amarelo (urgente).",
  performed_by: "Enf. Sandra Martins - COREN 789012",
  performed_at: 6.hours.ago
)

Event.create!(
  episode: episodio3,
  kind: :medical_consultation,
  description: "Paciente com quadro febril. Ausculta pulmonar: murmúrio vesicular diminuído em base direita, crepitações. Suspeita de pneumonia.\nSolicitado raio-X de tórax, hemograma, PCR. Iniciado antibioticoterapia empírica.",
  performed_by: "Dr. Fernando Souza - CRM 34567",
  performed_at: 5.5.hours.ago
)

Event.create!(
  episode: episodio3,
  kind: :exam_request,
  description: "Solicitados:\n- Raio-X de tórax (PA e perfil)\n- Hemograma completo\n- PCR (Proteína C Reativa)\n- Culturas (se necessário)",
  performed_by: "Dr. Fernando Souza - CRM 34567",
  performed_at: 5.hours.ago
)

# Episódio 4 - Alta (para mostrar episódio completo)
episodio4 = Episode.create!(
  patient: paciente1,
  chief_complaint: "Laceração em mão esquerda",
  triage_level: :green,
  unit: "Pronto-Socorro Adulto",
  admitted_at: 2.days.ago,
  status: :discharged
)

Event.create!(
  episode: episodio4,
  kind: :triage,
  description: "PA: 125/78 mmHg, FC: 72 bpm, Tax: 36.6°C\nPaciente com laceração de 3cm no dorso da mão esquerda por acidente doméstico com faca. Ferimento limpo, sangramento mínimo controlado com compressão local. Classificado como Verde (pouco urgente).",
  performed_by: "Enf. Tomás Ribeiro - COREN 345678",
  performed_at: 2.days.ago
)

Event.create!(
  episode: episodio4,
  kind: :medical_consultation,
  description: "Ferimento examinado. Laceração limpa, sem comprometimento de tendões ou nervos. Boa perfusão distal. Conduta: anestesia local, irrigação, sutura.",
  performed_by: "Dra. Juliana Mendes - CRM 23456",
  performed_at: 2.days.ago - 3.hours
)

Event.create!(
  episode: episodio4,
  kind: :evolution,
  description: "Ferimento suturado com 5 pontos simples de nylon. Profilaxia antitetânica realizada. Orientações sobre cuidados com o ferimento fornecidas. Paciente tolerou bem o procedimento.",
  performed_by: "Dra. Juliana Mendes - CRM 23456",
  performed_at: 2.days.ago - 2.5.hours
)

Event.create!(
  episode: episodio4,
  kind: :discharge,
  description: "Paciente recebeu alta em bom estado geral. Prescrições: Cefalexina 500mg 6/6h por 7 dias, Ibuprofeno 400mg se dor.\nOrientações: Manter ferimento limpo e seco, retornar em 10 dias para remoção de pontos, retornar imediatamente se sinais de infecção (vermelhidão, edema, febre).\nRetorno agendado com médico de família em 2 semanas.",
  performed_by: "Dra. Juliana Mendes - CRM 23456",
  performed_at: 2.days.ago - 2.hours
)

puts "\n" + "="*60
puts "✅ Banco de dados populado com sucesso!"
puts "="*60
puts "\nCriados:"
puts "  - #{Patient.count} pacientes"
puts "  - #{Episode.count} episódios (#{Episode.active.count} ativos, #{Episode.discharged.count} com alta)"
puts "  - #{Event.count} eventos"
puts "\nEpisódios Ativos por Nível de Triagem:"
puts "  - Vermelho: #{Episode.active.red.count}"
puts "  - Laranja: #{Episode.active.orange.count}"
puts "  - Amarelo: #{Episode.active.yellow.count}"
puts "  - Verde: #{Episode.active.green.count}"
puts "  - Azul: #{Episode.active.blue.count}"
puts "\nAcesse: http://localhost:3000"
puts "="*60
