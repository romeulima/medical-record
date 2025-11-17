# 📋 Medical Record - Manual do Usuário

## Índice
1. [Sobre o Sistema](#sobre-o-sistema)
2. [Funcionalidades](#funcionalidades)
3. [Conceitos Importantes](#conceitos-importantes)
4. [Como Usar o Sistema](#como-usar-o-sistema)
5. [Fluxos de Trabalho](#fluxos-de-trabalho)
6. [Perguntas Frequentes](#perguntas-frequentes)

---

## Sobre o Sistema

**Medical Record** é um sistema de prontuário eletrônico desenvolvido especificamente para automatizar processos em pronto-socorro. O sistema oferece visibilidade operacional em tempo real sobre todos os atendimentos em andamento, facilitando a gestão de pacientes e o registro cronológico de todos os eventos clínicos.

### Objetivo

Resolver os principais problemas de um pronto-socorro:
- ❌ **Antes:** Dificuldade em saber o status atual de cada paciente
- ✅ **Depois:** Painel centralizado mostrando todos os atendimentos ativos

- ❌ **Antes:** Perda de informações sobre quando e quem fez determinada ação
- ✅ **Depois:** Timeline completa com data/hora e responsável de cada evento

- ❌ **Antes:** Dificuldade em priorizar pacientes por gravidade
- ✅ **Depois:** Classificação visual por cor de triagem com alertas de tempo

### Tecnologias Utilizadas

- **Backend:** Ruby on Rails 8.0.3
- **Banco de dados:** PostgreSQL
- **Frontend:** ERB (Embedded Ruby) com CSS
- **Idioma:** Português (pt-BR)

---

## Funcionalidades

### 1. 👤 Gestão de Pacientes
- Cadastro completo de pacientes
- CPF único (evita duplicação)
- Histórico de todos os episódios do paciente
- Cálculo automático de idade

### 2. 🏥 Gestão de Episódios
- Criação de episódio ao dar entrada no PS
- Classificação de risco (triagem)
- Definição de unidade de atendimento
- Status automático baseado nos eventos

### 3. 📝 Registro de Eventos (Timeline)
- Triagem
- Consulta médica
- Exame solicitado
- Resultado de exame
- Evolução
- Alta
- Transferência

### 4. 📊 Painel de Episódios Ativos
- Visão geral de todos os atendimentos em andamento
- Contadores por nível de triagem
- Tempo de espera calculado automaticamente
- Alertas visuais para casos urgentes
- **Busca** por nome, CPF ou queixa principal

### 5. 🔍 Sistema de Busca
- Busca inteligente em episódios ativos
- Filtro por nome do paciente, CPF ou queixa
- Resultados em tempo real

---

## Conceitos Importantes

### Paciente
Pessoa cadastrada no sistema. Contém dados pessoais e histórico de episódios.

**Campos:**
- Nome e Sobrenome
- CPF (único no sistema)
- Data de Nascimento
- Telefone

### Episódio
Representa **uma entrada** no pronto-socorro. Cada vez que um paciente dá entrada, um novo episódio é criado.

**Campos:**
- Paciente vinculado
- Queixa principal (motivo da visita)
- Classificação de risco (triagem)
- Unidade de atendimento
- Status atual
- Data/hora de admissão

**Status possíveis:**
- 🟡 **Aguardando triagem** - Paciente acabou de chegar
- 🟢 **Em atendimento** - Sendo atendido pela equipe
- ⏳ **Aguardando exame** - Exames solicitados, aguardando resultados
- ✅ **Alta médica** - Atendimento finalizado
- ❌ **Cancelado** - Episódio cancelado

### Evento
Representa **uma ação** que aconteceu durante o episódio. É o que forma a linha do tempo.

**Tipos de eventos:**
- 🩺 **Triagem** - Aferição de sinais vitais e classificação inicial
- 👨‍⚕️ **Consulta médica** - Avaliação médica
- 📋 **Exame solicitado** - Solicitação de exames complementares
- 📊 **Resultado de exame** - Retorno com resultados
- 📝 **Evolução** - Anotações sobre evolução do quadro
- 🏥 **Alta** - Liberação do paciente
- 🚑 **Transferência** - Transferência para outro serviço

**Cada evento registra:**
- Tipo
- Descrição detalhada
- Quem realizou (profissional responsável)
- Quando (data e hora)

### Classificação de Risco (Triagem)

Sistema de cores para priorização:

| Cor | Significado | Tempo Esperado |
|-----|-------------|----------------|
| 🔴 **Vermelho** | Emergência | Imediato |
| 🟠 **Laranja** | Muito Urgente | 10 minutos |
| 🟡 **Amarelo** | Urgente | 60 minutos |
| 🟢 **Verde** | Pouco Urgente | 120 minutos |
| 🔵 **Azul** | Não Urgente | 240 minutos |

---

## Como Usar o Sistema

### Navegação Principal

O menu superior está sempre disponível:
- **Medical Record** (logo) - Vai para o Painel de Episódios Ativos
- **Episódios Ativos** - Dashboard principal
- **Pacientes** - Lista todos os pacientes cadastrados

---

## 🔄 Fluxos de Trabalho

### 📝 Fluxo 1: Novo Paciente Chegando ao PS

#### Passo 1: Verificar se o paciente já existe
1. Clique em **"Pacientes"** no menu
2. Procure o paciente na lista
3. Se não encontrar, prossiga para o cadastro

#### Passo 2: Cadastrar o Paciente (se novo)
1. Clique em **"Novo Paciente"**
2. Preencha os dados:
   - **Nome:** João
   - **Sobrenome:** Silva
   - **CPF:** 12345678900 (apenas números)
   - **Data de Nascimento:** 15/05/1980
   - **Telefone:** (11) 98765-4321
3. Clique em **"Salvar"**
4. Você será redirecionado para a página do paciente

#### Passo 3: Criar o Episódio
1. Na página do paciente, clique em **"Novo Episódio"**
2. Preencha:
   - **Queixa Principal:** "Dor abdominal intensa há 6 horas, febre e vômitos"
   - **Nível de Triagem:** Selecione a cor adequada (ex: Amarelo)
   - **Unidade:** "Pronto-Socorro Adulto"
3. Clique em **"Criar Episódio"**
4. O episódio é criado com status: **"Aguardando triagem"**

---

### 🩺 Fluxo 2: Realizar a Triagem

1. Acesse o episódio (via painel ou busca)
2. Role até **"Adicionar Novo Evento à Linha do Tempo"**
3. Preencha:
   - **Tipo de Evento:** Triagem
   - **Descrição:**
     ```
     PA: 140/90 mmHg
     FC: 88 bpm
     Tax: 37.8°C
     SatO2: 98%
     Paciente com dor abdominal em hipogástrio, 
     início há 6h, náuseas e vômitos.
     ```
   - **Realizado por:** "Enf. Maria Santos - COREN 12345"
4. Clique em **"Adicionar Evento"**
5. ✅ **Status muda automaticamente para "Em atendimento"**

---

### 👨‍⚕️ Fluxo 3: Consulta Médica

1. No mesmo episódio, adicione outro evento:
   - **Tipo:** Consulta médica
   - **Descrição:**
     ```
     Paciente com abdome tenso, doloroso à palpação.
     Sinal de Blumberg positivo.
     Suspeita de apendicite aguda.
     Conduta: solicitar hemograma e USG de abdome.
     ```
   - **Realizado por:** "Dr. João Oliveira - CRM 54321"
2. Clique em **"Adicionar Evento"**

---

### 📋 Fluxo 4: Solicitar Exames

1. Adicione evento:
   - **Tipo:** Exame solicitado
   - **Descrição:**
     ```
     Solicitados:
     - Hemograma completo
     - PCR
     - Ultrassonografia de abdome
     ```
   - **Realizado por:** "Dr. João Oliveira - CRM 54321"
2. Clique em **"Adicionar Evento"**
3. ✅ **Status muda automaticamente para "Aguardando exame"**

---

### 📊 Fluxo 5: Registrar Resultados

1. Quando os resultados chegarem, adicione:
   - **Tipo:** Resultado de exame
   - **Descrição:**
     ```
     Hemograma: leucocitose 15.000/mm³
     PCR: 120 mg/L (elevado)
     USG: apendicite aguda confirmada
     ```
   - **Realizado por:** "Lab. Análises Clínicas"
2. Clique em **"Adicionar Evento"**

---

### 📝 Fluxo 6: Evolução do Paciente

1. Para registrar atualizações sobre o quadro:
   - **Tipo:** Evolução
   - **Descrição:**
     ```
     Paciente encaminhado para cirurgia de emergência.
     Família orientada sobre procedimento.
     Termo de consentimento assinado.
     ```
   - **Realizado por:** "Dr. João Oliveira - CRM 54321"
2. Clique em **"Adicionar Evento"**

---

### 🏥 Fluxo 7: Dar Alta ao Paciente

1. Quando finalizar o atendimento:
   - **Tipo:** Alta
   - **Descrição:**
     ```
     Paciente submetido a apendicectomia sem intercorrências.
     Alta hospitalar com prescrição de antibióticos.
     Retorno ambulatorial em 7 dias.
     ```
   - **Realizado por:** "Dr. João Oliveira - CRM 54321"
2. Clique em **"Adicionar Evento"**
3. ✅ **Status muda para "Alta médica"**
4. ✅ **Episódio desaparece do painel de ativos**

---

### 🔍 Fluxo 8: Buscar um Paciente

#### Buscar episódio ativo:
1. Vá para **"Episódios Ativos"**
2. Digite no campo de busca:
   - Nome: "Maria"
   - CPF: "12345678900"
   - Queixa: "dor abdominal"
3. Clique em **"Buscar"**
4. Veja os resultados filtrados
5. Clique em **"Limpar"** para voltar a ver todos

#### Buscar histórico completo:
1. Vá para **"Pacientes"**
2. Encontre o paciente na lista
3. Clique no nome
4. Veja todos os episódios (ativos e antigos)

---

### 📊 Fluxo 9: Monitorar o Painel (Coordenador/Supervisor)

1. Acesse **"Episódios Ativos"**
2. Visualize:
   - **Contadores por cor** - Quantos de cada prioridade
   - **Tabela completa** - Todos os pacientes em atendimento
   - **Tempo de espera** - Alertas visuais:
     - 🔴 Vermelho se > 12h
     - 🟠 Laranja se > 6h
3. Priorize atendimentos baseado em:
   - Cor da triagem
   - Tempo de espera
   - Status atual

---

## Perguntas Frequentes

### 1. **Quando criar um novo episódio?**
Sempre que o paciente der **entrada no pronto-socorro**, mesmo que seja o mesmo paciente voltando. Cada entrada = novo episódio.

### 2. **Posso editar um evento depois de criado?**
Não. Por questões de auditoria e rastreabilidade, eventos não podem ser editados ou excluídos. Se houver erro, adicione um novo evento corrigindo a informação.

### 3. **O que significa cada status?**
- **Aguardando triagem:** Paciente acabou de chegar, não foi avaliado ainda
- **Em atendimento:** Equipe está cuidando do paciente
- **Aguardando exame:** Exames foram solicitados, aguardando resultados
- **Alta médica:** Atendimento finalizado, paciente liberado

### 4. **Como o status é atualizado?**
Automaticamente, baseado nos eventos:
- Evento de **Triagem** ou **Consulta** → "Em atendimento"
- Evento de **Exame solicitado** → "Aguardando exame"
- Evento de **Alta** → "Alta médica"

### 5. **Por que um episódio desapareceu do painel?**
Episódios com status "Alta médica" ou "Cancelado" não aparecem no painel de ativos. Eles ficam no histórico do paciente.

### 6. **Como ver o histórico completo de um paciente?**
1. Vá em **"Pacientes"**
2. Clique no nome do paciente
3. Veja todos os episódios (ativos e antigos)

### 7. **Posso ter dois episódios ativos para o mesmo paciente?**
Sim, tecnicamente o sistema permite. Porém, no dia a dia de um PS, normalmente um paciente tem apenas um episódio ativo por vez.

### 8. **O que acontece se eu registrar Alta sem registrar os outros eventos?**
O sistema permite. Você pode registrar Alta diretamente, mas perde a rastreabilidade. O ideal é registrar todos os eventos importantes.

### 9. **Como funciona o cálculo de tempo de espera?**
É calculado automaticamente:
- Tempo desde a admissão (entrada) até agora
- Atualiza em tempo real ao recarregar a página
- Alertas visuais quando ultrapassa:
  - 6 horas (laranja)
  - 12 horas (vermelho)

### 10. **A busca diferencia maiúsculas e minúsculas?**
Não. Você pode buscar "maria", "Maria" ou "MARIA" que o resultado será o mesmo.

### 11. **Posso deletar um paciente?**
Não. O sistema não permite deletar pacientes por questões de auditoria e conformidade com regulamentações de saúde.

### 12. **O que significa ILIKE na busca?**
É a função do PostgreSQL que faz busca case-insensitive (não diferencia maiúsculas/minúsculas) e permite usar `%` como coringa para buscar qualquer parte do texto.

---

## 🎯 Boas Práticas

### ✅ Faça:
- ✅ Registre TODOS os eventos importantes
- ✅ Seja descritivo nas anotações (sinais vitais, observações, condutas)
- ✅ Sempre identifique o profissional responsável com registro (CRM, COREN)
- ✅ Use o painel de ativos para monitorar tempos de espera
- ✅ Priorize casos vermelhos e laranjas
- ✅ Atualize o status através dos eventos

### ❌ Evite:
- ❌ Criar episódio sem registrar eventos subsequentes
- ❌ Deixar episódios "pendurados" sem finalizar
- ❌ Descrições vagas como "paciente bem"
- ❌ Esquecer de dar alta quando o paciente for liberado

---

## 📞 Suporte

Em caso de dúvidas ou problemas técnicos, entre em contato com a equipe de TI ou consulte o administrador do sistema.

---

## 📝 Notas da Versão

**Versão:** 1.0 MVP  
**Data:** Novembro 2024  
**Idioma:** Português (pt-BR)  

### Funcionalidades desta versão:
- Cadastro de pacientes
- Gestão de episódios
- Timeline de eventos
- Painel de episódios ativos
- Sistema de busca
- Classificação de risco
- Atualização automática de status
- Interface em português

---

**Desenvolvido para automatizar processos em pronto-socorro e melhorar a visibilidade operacional.**

