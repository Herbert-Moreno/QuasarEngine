
## Estrutura do Motor

```text
Engine (biblioteca vinculada, executada continuamente pelo MPU)
└── Core
    ├── Renderer           # Responsável pela renderização e composição do framebuffer
    ├── Physics            # Responsável pela lógica de física básica
    ├── Meshes             # Carregamento e gerenciamento de malhas
    ├── Audio              # Processamento e reprodução de áudio
    ├── Images             # Carregamento e gerenciamento de imagens em arrays
    ├── LuaI               # Interpretador Lua
    ├── Math               # Funções e utilitários matemáticos
    └── DefaultComponents  # Componentes padrão da engine

Game
├── Engine                 # Vincula a biblioteca da engine durante a execução
├── Lua Runtime            # Injeta código Lua no ambiente de execução
└── Game Content           # Armazena o conteúdo do jogo em valores simplificados e serializáveis
```