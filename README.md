# 🏦 Dart Bank

**Dart Bank** é uma aplicação de console desenvolvida em Dart que simula um sistema bancário completo, permitindo criação de contas, transferências e persistência de dados.

Este projeto foi desenvolvido durante o **Curso de Dart da Alura**, como parte da **Imersão Digital Santander**.

O foco principal deste desafio foi aprofundar os conhecimentos em **Tratamento de Exceções**, **Comunicação HTTP** e **Fluxo Assíncrono com Streams**.

## 🚀 Funcionalidades

O sistema conta com um assistente virtual ("Lewis") que guia o usuário através das opções:

* **Gerenciamento de Contas:**
    * Visualizar todas as contas cadastradas.
    * Adicionar novas contas (com validação de ID).
    * Deletar contas existentes.
* **Transações Financeiras:**
    * Realizar transferências entre contas.
    * Cálculo automático de taxas baseado no tipo da conta (VIP, Premium, etc.).
    * Histórico de transações salvas na nuvem.
* **Sistema de Logs:** Monitoramento de operações em tempo real via *Streams*.

## 🛠️ Tecnologias e Conceitos Aplicados

* **Dart Lang:** Linguagem base do projeto.
* **Orientação a Objetos:** Separação clara entre *Models*, *Services* e *Screens*.
* **HTTP Requests:** Uso do pacote `http` para operações GET e POST na API do GitHub Gists.
* **Streams & StreamController:** Utilizados para criar um sistema de log assíncrono que monitora as ações do `AccountService` e `TransactionService`.
* **Tratamento de Exceções Personalizadas:** Criação de erros específicos para regras de negócio:
    * `SenderNotExistException`: Quando o remetente não é encontrado.
    * `ReceiverNotExistException`: Quando o destinatário não existe.
    * `InsufficientFundsException`: Quando o saldo é menor que o valor da transferência + taxas.
* **JSON Serialization/Deserialization:** Conversão de objetos Dart para JSON e vice-versa (`dart:convert`).

## ⚙️ Arquitetura do Projeto

O código está organizado nas seguintes camadas:

* `screens/`: Interface do usuário (CLI) e interação com o usuário (`stdin`).
* `services/`: Lógica de negócios e comunicação com a API externa.
* `models/`: Representação dos dados (Conta e Transação).
* `exceptions/`: Classes de erros personalizados.
* `helpers/`: Classes auxiliares (ex: Cálculo de taxas por tipo de conta).

### 💸 Sistema de Taxas (HelperTaxes)

As taxas de transferência variam de acordo com o nível da conta (nomes fictícios baseados em doces):
* **Ambrosia:** 0.5%
* **Canjica:** 0.33%
* **Pudim:** 0.25%
* **Brigadeiro:** 0.01%
* *Padrão:* 1.0%

## 🔧 Como Executar o Projeto

### Pré-requisitos
* [Dart SDK](https://dart.dev/get-dart) instalado.
* Uma conta no GitHub (para criar o Gist e gerar o Token).

### Passo a Passo

1.  **Clone o repositório:**
    ```bash
    git clone [https://github.com/Marcus-Diasdev/dart-bank.git](https://github.com/Marcus-Diasdev/dart-bank.git)
    cd dart-bank
    ```

2.  **Instale as dependências:**
    ```bash
    dart pub get
    ```

3.  **Configuração da API Key (Token):**
    Você precisa de um *Personal Access Token* do GitHub com permissão de criar Gists.
    * Gere um token em: [GitHub Settings > Tokens](https://github.com/settings/tokens).
    * Crie um arquivo `api_key.dart` na pasta `lib/api_key/`.
    * Adicione sua chave:
        ```dart
        const String apiKey = "SEU_TOKEN_AQUI";
        ```

4.  **Configuração do Gist (Banco de Dados):**
    Como o projeto usa o Gist como banco de dados, você precisa criar o seu próprio para ter permissão de escrita.

    * Vá em [gist.github.com](https://gist.github.com/).
    * Crie um novo Gist Público ou Secreto.
    * Crie dois arquivos dentro deste Gist com os seguintes nomes e conteúdos iniciais (arrays vazios):
        * Nome do arquivo: `accounts.json` -> Conteúdo: `[]`
        * Nome do arquivo: `transaction.json` -> Conteúdo: `[]`
    * Clique em "Create Gist".
    * Copie o **ID do Gist** que aparece na URL do navegador (ex: `https://gist.github.com/usuario/SEU_ID_AQUI`).

5.  **Atualizar a URL no Código:**
    * Abra o arquivo `lib/url.dart`.
    * Atualize a variável `url` com o endereço da API apontando para o seu ID:
        ```dart
        // Substitua 'SEU_ID_AQUI' pelo ID que você copiou no passo anterior
        String url = "[https://api.github.com/gists/SEU_ID_AQUI](https://api.github.com/gists/SEU_ID_AQUI)";
        ```

6.  **Execute a aplicação:**
    ```bash
    dart run bin/main.dart
    ```

## 📚 Contexto e Aprendizados

Desenvolvido na **Imersão Digital Santander (Alura)**, este projeto foi fundamental para compreender como lidar com erros de forma profissional em Dart.

Aprendi que **exceções** não servem apenas para "avisar que algo deu errado", mas podem controlar o fluxo da aplicação e fornecer feedback preciso ao usuário. Além disso, a implementação de **Streams** permitiu observar eventos do sistema de forma reativa, simulando um ambiente real de logs de servidor.

---

<div align="center">
  Feito com 💙 por <a href="https://www.linkedin.com/in/marcus-dias-63a364221/">Marcus Dias</a>
</div>
