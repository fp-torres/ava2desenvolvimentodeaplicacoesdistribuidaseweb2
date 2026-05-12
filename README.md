# 🧮 Calculadora Web MVC - JSP & Servlets

![Java](https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=java&logoColor=white)
![JSP](https://img.shields.io/badge/JSP-007396?style=for-the-badge&logo=java&logoColor=white)
![Maven](https://img.shields.io/badge/Maven-C71A36?style=for-the-badge&logo=apachemaven&logoColor=white)
![Tomcat](https://img.shields.io/badge/Tomcat-F8DC75?style=for-the-badge&logo=apachetomcat&logoColor=black)

> Projeto desenvolvido como requisito de avaliação acadêmica para o curso de **Análise e Desenvolvimento de Sistemas** da **Universidade Veiga de Almeida (UVA)**.

---

## 📌 Sobre o Projeto

Este projeto consiste em uma aplicação web de calculadora construída na plataforma Java EE. O principal objetivo acadêmico é demonstrar a separação de responsabilidades no desenvolvimento web através do padrão arquitetural **MVC (Model-View-Controller)**, garantindo que o código de apresentação (HTML/CSS) fique isolado da lógica de negócio (Java).

A interface foi projetada com uma abordagem **Mobile-First**, garantindo 100% de responsividade em qualquer tamanho de tela.

### ⚙️ Funcionalidades e Regras de Negócio

- **Operações Matemáticas:** Adição (+), Subtração (-), Multiplicação (*) e Divisão (/).
- **Validação de Tipagem:** Conversão de `String` para `Float` utilizando o método `Float.parseFloat()`, com tratamento de exceções (`NumberFormatException`) para bloquear entradas alfabéticas.
- **Validação de Divisão por Zero:** Bloqueio de operação matemática inválida no *backend*.
- **Retenção de Estado:** Os valores digitados e a operação selecionada são mantidos na tela após o recarregamento.
- **Formatação de Saída:** Exibição do resultado matemático completo com precisão de casas decimais (ex: `10.000000 * 2.300000 = 23.000000`).

---

## 🏛️ Arquitetura e Componentes (MVC)

O projeto distribui as responsabilidades entre os seguintes componentes:

1. **View (`calcula.jsp`):** 
   Responsável estritamente pela camada de apresentação. Contém o formulário HTML, o CSS fluido/responsivo e utiliza a *Expression Language* (`EL`) para interceptar e exibir as mensagens de erro ou resultados devolvidos pelo servidor, sem a necessidade de embutir lógicas complexas (`<% %>`) no HTML.

2. **Controller (`Calculo.java` - *Servlet*):** 
   Classe Java que gerencia o fluxo da aplicação. Suas funções incluem:
   - Receber os dados da requisição HTTP (*Request*).
   - Realizar as validações de *Parse* e regras matemáticas.
   - Definir os atributos de resposta e repassar o controle (via `RequestDispatcher.forward`) de volta para a página JSP específica para exibição (*Response*).

3. **Contêiner Web (Tomcat):** 
   Servidor de aplicação responsável por gerenciar o ciclo de vida do *Servlet*, traduzir dinamicamente a página JSP e lidar com o protocolo HTTP.

---

## 🚀 Como Executar o Projeto

### Pré-requisitos
- Sistema Operacional: Linux / Windows / macOS
- **JDK 8** (ou superior) instalado.
- **Apache Maven** instalado e configurado no `PATH`.

### Passo a Passo

1. Abra o terminal do seu sistema ou o terminal integrado da IDE.
2. Navegue até o diretório raiz do projeto (onde se encontra o arquivo `pom.xml`):
   ```bash
   cd caminho/para/ava2desenvolvimento
   
Execute o comando de build e deploy através do plugin do Maven:

Bash
mvn tomcat7:run

4. Aguarde o download das dependências e a inicialização do servidor.
5. Abra o navegador web e acesse a URL:
   ```text
   http://localhost:8080/calcula.jsp
   
(Para encerrar a execução do servidor, pressione Ctrl + C no terminal).



👨‍💻 Autor
Felipe Torres de Araujo

Graduando em Análise e Desenvolvimento de Sistemas

Universidade Veiga de Almeida (UVA)