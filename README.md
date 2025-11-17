# Medical Record - Emergency Department System

Sistema de prontuário eletrônico para automatizar processos em pronto-socorro.

## Funcionalidades

### ✅ MVP Implementado

#### 1. 👤 Gestão de Pacientes
- Cadastro completo: nome, sobrenome, CPF, data de nascimento, telefone
- **CPF único** (evita duplicação de cadastros)
- Cálculo automático de idade
- Histórico de todos os episódios do paciente
- Edição de dados cadastrais

#### 2. 🏥 Gestão de Episódios
- Criação de episódio ao dar entrada no PS
- **Queixa principal** (motivo da visita)
- **Classificação de risco** (triagem):
  - 🔴 Vermelho (Emergência)
  - 🟠 Laranja (Muito Urgente)
  - 🟡 Amarelo (Urgente)
  - 🟢 Verde (Pouco Urgente)
  - 🔵 Azul (Não Urgente)
- Definição de **unidade de atendimento**
- **Status automático** baseado nos eventos:
  - Aguardando triagem
  - Em atendimento
  - Aguardando exame
  - Alta médica
  - Cancelado
- Data/hora de admissão (registro automático)

#### 3. 📝 Timeline de Eventos
- **7 tipos de eventos**:
  - 🩺 Triagem
  - 👨‍⚕️ Consulta médica
  - 📋 Exame solicitado
  - 📊 Resultado de exame
  - 📝 Evolução
  - 🏥 Alta
  - 🚑 Transferência
- Cada evento registra:
  - Descrição detalhada
  - Profissional responsável (com registro)
  - Data/hora exata
- **Timeline cronológica** (ordem temporal)
- **Atualização automática de status** baseada nos eventos
- Imutabilidade (não pode editar/deletar para auditoria)

#### 4. 📊 Painel de Episódios Ativos
- **Dashboard operacional** em tempo real
- **Contadores por nível de triagem** (quantidade em cada cor)
- **Listagem completa** de todos os episódios ativos
- **Cálculo automático de tempo de espera**
- **Alertas visuais**:
  - 🟠 Laranja: espera > 6 horas
  - 🔴 Vermelho: espera > 12 horas
- Informações exibidas:
  - Nome do paciente
  - Classificação de risco (badge colorido)
  - Status atual
  - Queixa principal
  - Unidade
  - Data/hora de entrada
  - Tempo de espera

#### 5. 🔍 Sistema de Busca
- **Busca inteligente** em episódios ativos
- Filtro por:
  - Nome do paciente (primeiro ou sobrenome)
  - CPF
  - Queixa principal
- **Case-insensitive** (não diferencia maiúsculas/minúsculas)
- Busca parcial (encontra qualquer parte do texto)
- Contador de resultados
- Botão "Limpar" para voltar à visualização completa

#### 6. 🌐 Internacionalização (I18n)
- **Interface 100% em português** (pt-BR)
- Traduções de:
  - Models e atributos
  - Enums (status, triagem, tipos de eventos)
  - Todas as views e mensagens
  - Formatos de data/hora brasileiros
- Nomes de meses e dias em português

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

## Como Usar o Sistema

### 🏠 Navegação

- **Página Inicial**: Dashboard de Episódios Ativos (`/episodes`)
- **Menu Superior**:
  - Medical Record → Volta para dashboard
  - Episódios Ativos → Dashboard operacional
  - Pacientes → Lista todos os pacientes

### 📋 Fluxo Completo de Atendimento

#### 1️⃣ Novo Paciente Chegando ao PS

**Passo 1: Cadastrar o Paciente (se novo)**
- Vá em "Pacientes" → "Novo Paciente"
- Preencha: Nome, Sobrenome, CPF, Data de Nascimento, Telefone
- Clique em "Salvar"

**Passo 2: Criar Episódio de Atendimento**
- Na página do paciente, clique em "Novo Episódio"
- Preencha:
  - Queixa Principal: "Dor abdominal intensa há 6 horas"
  - Nível de Triagem: Selecione a cor (Vermelho, Laranja, Amarelo, Verde, Azul)
  - Unidade: "Pronto-Socorro Adulto"
- Clique em "Criar Episódio"
- Status inicial: **Aguardando triagem**

#### 2️⃣ Registrar Eventos na Timeline

**Triagem** (Enfermagem)
- Acesse o episódio
- Adicione evento tipo "Triagem"
- Descreva: sinais vitais (PA, FC, Tax, SatO2), queixa
- Informe o profissional: "Enf. Maria Santos - COREN 12345"
- ✅ Status muda para: **Em atendimento**

**Consulta Médica**
- Adicione evento tipo "Consulta médica"
- Descreva: exame físico, hipótese diagnóstica, conduta
- Informe o médico: "Dr. João Silva - CRM 54321"

**Exames Solicitados**
- Adicione evento tipo "Exame solicitado"
- Liste os exames: hemograma, RX, USG, etc.
- ✅ Status muda para: **Aguardando exame**

**Resultados**
- Adicione evento tipo "Resultado de exame"
- Descreva os achados

**Alta Médica**
- Adicione evento tipo "Alta"
- Descreva: condição de saída, prescrições, orientações
- ✅ Status muda para: **Alta médica**
- ✅ Episódio sai do painel de ativos

#### 3️⃣ Monitorar o Painel de Ativos

- Acesse "Episódios Ativos"
- Visualize:
  - **Contadores por cor**: quantos pacientes em cada prioridade
  - **Tabela completa**: todos os atendimentos em andamento
  - **Tempo de espera**: alerta visual se > 6h (laranja) ou > 12h (vermelho)
- **Buscar**: digite nome, CPF ou queixa para filtrar

#### 4️⃣ Buscar Pacientes

**Buscar episódio ativo:**
- No painel de "Episódios Ativos"
- Digite no campo de busca: nome, CPF ou palavras da queixa
- Clique em "Buscar"

**Ver histórico completo:**
- Vá em "Pacientes"
- Clique no nome do paciente
- Veja todos os episódios (ativos e finalizados)

### 🎯 Conceitos Importantes

**Classificação de Risco (Triagem)**
- 🔴 **Vermelho**: Emergência (atendimento imediato)
- 🟠 **Laranja**: Muito urgente (10 minutos)
- 🟡 **Amarelo**: Urgente (60 minutos)
- 🟢 **Verde**: Pouco urgente (120 minutos)
- 🔵 **Azul**: Não urgente (240 minutos)

**Status do Episódio** (atualiza automaticamente)
- 🟡 Aguardando triagem → Paciente acabou de chegar
- 🟢 Em atendimento → Sendo atendido
- ⏳ Aguardando exame → Exames solicitados
- ✅ Alta médica → Finalizado
- ❌ Cancelado

**Eventos** (formam a timeline)
- Cada ação importante vira um evento
- Registra: o que, quem fez, quando
- Não pode ser editado (auditoria)

## Dados de Exemplo

Execute `bin/rails db:seed` para criar:
- 3 pacientes
- 4 episódios (3 ativos, 1 finalizado)
- Timeline completa com múltiplos eventos

## 📚 Documentação Completa

Para um guia detalhado com todos os fluxos de trabalho, perguntas frequentes e boas práticas, consulte:

👉 **[MANUAL_DO_USUARIO.md](MANUAL_DO_USUARIO.md)** - Manual completo do usuário

## Próximos Passos (Fora do MVP)

- [ ] Autenticação de usuários (Devise)
- [ ] Roles (médico, enfermeiro, admin)
- [ ] Filtros avançados (por data, unidade, status)
- [ ] Relatórios e estatísticas
- [ ] Impressão de documentos (receitas, atestados)
- [ ] Integração com sistemas externos (laboratório, PACS)
- [ ] Notificações em tempo real (ActionCable)
- [ ] Máquina de estados com AASM
- [ ] Dashboard administrativo
- [ ] Logs de auditoria detalhados

## 🤝 Contribuindo

Este é um projeto MVP. Sugestões e melhorias são bem-vindas!

## 📄 Licença

MIT
