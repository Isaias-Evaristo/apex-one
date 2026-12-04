# Apex One

Aplicativo multiplataforma de carteira digital desenvolvido com Flutter e Dart.

O Apex One apresenta uma experiência financeira clara e organizada, com identidade visual própria representada por uma pilha de cédulas — símbolo de organização, segurança e controle financeiro.

A interface é projetada com prioridade visual para iOS, mantendo compatibilidade com Android e Web.

## Estado atual

O fluxo principal da interface está concluído e funcionando:

**Splash → Home → Adicionar cartão → Validação → Carregamento → Novo cartão na pilha**

## Demonstração

<p align="center">
  <img src="docs/demo/apex-one-demonstracao.gif" alt="Demonstração do aplicativo Apex One" width="385">
</p>

## Funcionalidades implementadas

- Tela de abertura com notas caindo e formando uma pilha.
- Transição suave entre Splash e Home.
- Identidade visual própria do Apex One.
- Símbolo desenhado diretamente em Flutter com `CustomPaint`.
- Ícone e tela de abertura nativa no Android.
- Saudação personalizada.
- Saldo e cartão virtual em reais.
- Pilha animada com até quatro cartões visíveis.
- Cadastro de novos cartões.
- Formatação automática do número do cartão.
- Formatação automática da validade.
- Validação do número, validade e CVV.
- Identificação visual da bandeira VISA.
- Simulação de carregamento durante o cadastro.
- Preservação do saldo ao adicionar um novo cartão.
- Ações rápidas com feedback visual.
- Lista reativa com onze despesas fictícias.
- Cores próprias para cada categoria de despesa.
- Barra de navegação flutuante e animada.
- Estados vazios para cartões e despesas.
- Layout adaptado para diferentes tamanhos de tela.
- Prévia Web em dispositivos iPhone pelo Blisk.
- Testes automatizados do fluxo principal.

## Arquitetura

O código está organizado por responsabilidades:

```text
lib/
├── app/
├── core/
│   ├── theme/
│   └── widgets/
├── features/
│   ├── cards/
│   ├── home/
│   └── splash/
├── models/
├── state/
├── tools/
├── utils/
└── main.dart
```

A aplicação utiliza `ValueNotifier` e `ValueListenableBuilder` para atualizar cartões e despesas sem dependências externas de gerenciamento de estado.

## Próximas evoluções

- Criar uma API própria em Java.
- Definir e integrar um banco de dados.
- Persistir cartões e despesas.
- Criar autenticação de usuários.
- Implementar as telas de cartões, análises e perfil.
- Validar a compilação nativa em um Mac com Xcode.
- Preparar a publicação para Android e iOS.

## Tecnologias e ferramentas

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![iOS](https://img.shields.io/badge/iOS-15191E?style=for-the-badge&logo=apple&logoColor=white)
![Android](https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)
![Web](https://img.shields.io/badge/Web-28A99E?style=for-the-badge&logo=googlechrome&logoColor=white)
![Android Studio](https://img.shields.io/badge/Android_Studio-3DDC84?style=for-the-badge&logo=androidstudio&logoColor=white)
![Visual Studio Code](https://img.shields.io/badge/VS_Code-007ACC?style=for-the-badge&logo=visualstudiocode&logoColor=white)
![Blisk](https://img.shields.io/badge/Blisk-1769AA?style=for-the-badge&logoColor=white)
![Git](https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)

## Como executar

Baixe as dependências padrão:

```powershell
flutter pub get
```

Verifique os dispositivos disponíveis:

```powershell
flutter devices
```

Execute em um dispositivo conectado:

```powershell
flutter run
```

Para iniciar a versão Web em uma porta fixa:

```powershell
flutter run -d web-server --web-port 8080
```

Depois acesse no navegador ou no Blisk:

```text
http://localhost:8080
```

## Qualidade do código

O projeto é verificado antes de cada atualização:

```powershell
dart format lib test
flutter analyze
flutter test
```

## Plataformas

- iOS como prioridade visual.
- Android como plataforma móvel compatível.
- Web como ambiente de demonstração no Windows.

A compilação nativa para iOS exige macOS e Xcode. No Windows, a versão Web pode ser visualizada dentro de uma moldura de iPhone pelo Blisk.

## Dados demonstrativos

Todos os nomes, saldos, cartões e despesas apresentados no aplicativo são fictícios e utilizados exclusivamente para demonstrar o funcionamento da interface.

## Contato

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Isaias_Evaristo-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white&labelColor=0A66C2)](https://www.linkedin.com/in/isaias-evaristo-69504b430)

[![Email](https://img.shields.io/badge/Email-Contato-EA4335?style=for-the-badge&logo=microsoftoutlook&logoColor=white&labelColor=EA4335)](mailto:isaias-evaristo156@hotmail.com)