LocalVault
Atividade Prática — Aula 13

Disciplina: Desenvolvimento para Dispositivos Móveis (5ª Fase ADS)

Instituição: Faculdade Senac Joinville (2026/05)

Aluno: Lucas Medeira

📖 Sobre o Projeto
O LocalVault é um aplicativo construído em Flutter com foco na exploração e implementação de diferentes estratégias de persistência de dados locais. O projeto integra três soluções distintas (SharedPreferences, Hive e Flutter Secure Storage), aplicando boas práticas de arquitetura, privacidade e conceitos fundamentais da Lei Geral de Proteção de Dados (LGPD).

✨ Funcionalidades Implementadas
⚙️ 1. Configurações do App (SharedPreferences)
Tema: Alternância e persistência de modo Claro/Escuro.

Idioma: Seletor de idioma (Português/Inglês) com salvamento de preferência.

Notificações: Toggle para ativar/desativar alertas.

Comportamento: As preferências são carregadas automaticamente durante a inicialização do app.

👤 2. Perfil do Usuário (Hive)
Estrutura de Dados: Modelo UserProfile contendo nome, email, dataCadastro e pontuacao.

Serialização: Utilização de TypeAdapter com as anotações @HiveType(typeId: 0) e @HiveField.

Gestão de Dados: Interface para salvar, editar e exibir as informações do perfil.

LGPD: Inclusão de um botão "Limpar Dados" com confirmação prévia, garantindo o Direito ao Esquecimento do usuário.

🛡️ 3. Armazenamento Seguro (flutter_secure_storage)
Autenticação: Simulação de salvamento de um token de autenticação fictício.

Segurança: Persistência utilizando os cofres nativos do sistema operacional (Keychain no iOS e Keystore no Android).

Controle: Opções integradas para gravar, recuperar e excluir o token de forma segura.

🚀 4. Bônus — Migração de Dados (MigrationService)
Lógica implementada para detectar versões do app via SharedPreferences (app_version).

Migração automática de dados legados (v1: user_name e user_email soltos no SharedPreferences) para a nova estrutura arquitetural (v2: Box profile do Hive).

📂 Estrutura do Projeto
Plaintext
lib/
├── main.dart
├── models/
│   ├── user_profile.dart       # HiveObject + @HiveType
│   └── user_profile.g.dart     # TypeAdapter gerado pelo build_runner
├── services/
│   ├── settings_service.dart   # Integração com SharedPreferences
│   ├── storage_service.dart    # Integração com flutter_secure_storage
│   └── migration_service.dart  # Bônus: Regras de migração v1 -> v2
└── screens/
    ├── home_screen.dart
    ├── settings_screen.dart
    └── profile_screen.dart
🧠 Decisões Arquiteturais e Persistência
A escolha de três tecnologias diferentes no mesmo aplicativo foi proposital para adequar a ferramenta certa ao tipo de dado manipulado:

SharedPreferences (Configurações):

Ideal para armazenar configurações de interface (como dark mode e idioma). Por lidar apenas com tipos primitivos simples (bool, String) e ter estrutura de chave-valor direta, oferece o menor overhead possível, sem a necessidade de tabelas ou adaptadores.

Hive (Perfil do Usuário):

Como o perfil é um objeto estruturado com múltiplos campos (String, DateTime, int), o Hive se destaca. Sendo um banco NoSQL local de alto desempenho, ele serializa objetos customizados rapidamente via TypeAdapter, dispensando a complexidade e a verbosidade de consultas SQL (como no SQLite) para armazenar apenas um registro de perfil.

Flutter Secure Storage (Tokens e Credenciais):

Tokens de autenticação são dados sensíveis e nunca devem ser armazenados em texto puro. Essa biblioteca delega o armazenamento para o Keychain (iOS) e o Keystore (Android), aplicando a criptografia nativa do sistema operacional e garantindo que o token não seja exposto caso o dispositivo seja comprometido.

⚖️ Reflexão e Conformidade: LGPD
"Se este app fosse publicado na Play Store, quais dados ele estaria coletando e armazenando? Como você garantiria que o usuário está ciente disso e pode excluir seus dados?"

O LocalVault armazena localmente o perfil (nome, email, data de cadastro, pontuação), as preferências de uso (tema, idioma, notificações) e um token de autenticação. Para garantir conformidade com a Lei Geral de Proteção de Dados (LGPD), as seguintes diretrizes seriam/foram aplicadas:

Transparência e Consentimento: Exibição de um Termo de Privacidade na primeira inicialização, deixando claro de forma simples quais dados são coletados, que são armazenados apenas localmente (sem envio a servidores de terceiros) e qual a sua finalidade.

Minimização de Dados: O app coleta estritamente o necessário para seu funcionamento técnico e de interface, sem solicitar dados excessivos.

Direito ao Esquecimento (Art. 18): O botão "Limpar Dados (LGPD)" na tela de Perfil dá ao usuário total autonomia. Em um ambiente de produção, essa função executaria um "factory reset" no app, limpando os registros do Hive, as chaves do SharedPreferences e o cofre do Secure Storage em uma única ação.

Segurança by Design: A utilização do flutter_secure_storage garante que informações críticas (tokens) possuam o tratamento de segurança exigido pela legislação (criptografia).

Auditoria Visual: Fornecer à interface do usuário clareza sobre o que está salvo (como na tela de perfil que exibe os dados exatos contidos no banco).

🛠️ Como Executar o Projeto
Para clonar e rodar o aplicativo localmente, siga os passos abaixo:

Bash
# 1. Baixe as dependências do projeto
flutter pub get

# 2. Execute o build_runner (se houver alteração nos modelos do Hive)
flutter packages pub run build_runner build --delete-conflicting-outputs

# 3. Execute o aplicativo
flutter run
🧪 Testes
Para rodar a suíte de testes do projeto:

Bash
flutter test

Desenvolvido para fins acadêmicos.