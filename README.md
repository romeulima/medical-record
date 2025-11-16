# Medical Record - Emergency Department System

Sistema de prontuário eletrônico para automatizar processos em pronto-socorro.

## Funcionalidades

### ✅ MVP Implementado

1. **Cadastro de Pacientes**
   - Nome completo, CPF, data de nascimento, telefone
   - Validação de CPF único

2. **Registro de Episódios de Atendimento**
   - Vincular episódio ao paciente
   - Motivo da visita (chief complaint)
   - Classificação de risco (triage level): Red, Orange, Yellow, Green, Blue
   - Unidade de atendimento
   - Status: awaiting_triage, in_care, awaiting_exam, discharged, cancelled

3. **Timeline de Eventos**
   - Tipos: triage, medical_consultation, exam_request, exam_result, evolution, discharge, transfer
   - Descrição detalhada, profissional responsável, timestamp
   - Atualização automática de status do episódio

4. **Painel de Episódios Ativos**
   - Dashboard operacional com visibilidade de todos os episódios ativos
   - Contadores por classificação de risco
   - Tempo de espera calculado automaticamente
   - Alerta visual para espera > 4 horas

## Stack Tecnológica

- **Ruby**: 3.4.5
- **Rails**: 8.0.3
- **Database**: PostgreSQL
- **Frontend**: ERB, CSS puro (sem frameworks)
- **Assets**: Propshaft

## Requisitos

- Ruby 3.4.5
- PostgreSQL
- Bundler

## Instalação

```bash
# Clone o repositório
git clone <repo-url>
cd medical_record

# Instale as dependências
bundle install

# Configure o banco de dados
bin/rails db:create
bin/rails db:migrate

# (Opcional) Popule com dados de exemplo
bin/rails db:seed

# Inicie o servidor
bin/rails server
```

Acesse: http://localhost:3000

## Estrutura do Projeto

### Models

- **Patient**: Paciente com dados pessoais
- **Episode**: Episódio de atendimento (entrada no PS)
- **Event**: Eventos que acontecem durante o episódio

### Controllers

- **PatientsController**: CRUD de pacientes
- **EpisodesController**: Gerenciamento de episódios + dashboard
- **EventsController**: Registro de eventos na timeline

### Views

```
app/views/
├── patients/
│   ├── index.html.erb    # Lista de pacientes
│   ├── show.html.erb     # Detalhe + episódios do paciente
│   ├── new.html.erb      # Novo paciente
│   ├── edit.html.erb     # Editar paciente
│   └── _form.html.erb    # Form reutilizável
├── episodes/
│   ├── index.html.erb    # Dashboard de episódios ativos
│   ├── show.html.erb     # Detalhe + timeline
│   └── new.html.erb      # Novo episódio
└── events/
    └── _form.html.erb    # Form para adicionar evento
```

## Fluxo Típico de Uso

1. **Cadastrar Paciente**: `/patients/new`
2. **Criar Episódio**: Na página do paciente, clicar em "New Episode"
3. **Visualizar Dashboard**: `/episodes` - ver todos os atendimentos ativos
4. **Adicionar Eventos**: Na página do episódio, preencher formulário de evento
5. **Status atualiza automaticamente**: Consulta médica → in_care, Solicitar exame → awaiting_exam, Alta → discharged

## Dados de Exemplo

Execute `bin/rails db:seed` para criar:
- 3 pacientes
- 4 episódios (3 ativos, 1 finalizado)
- Timeline completa com múltiplos eventos

## Próximos Passos (Fora do MVP)

- [ ] Autenticação de usuários (Devise)
- [ ] Roles (médico, enfermeiro, admin)
- [ ] Busca e filtros avançados
- [ ] Relatórios e estatísticas
- [ ] Impressão de documentos
- [ ] Integração com sistemas externos
- [ ] Notificações em tempo real (ActionCable)
- [ ] Máquina de estados com AASM

## Licença

MIT
