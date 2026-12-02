
##Estrutura do Motor
── Engine (como linked-library sempre rodando pelo MPU)
    └── Core
        ├── Renderer (responsável por renderizar e juntar num framebuffer)
        ├── Physics (responsável por toda lógica fisica simples)
        ├── Meshes (carregador de malhas)
        ├── Audio (audio)
        ├── Images (carregador de imagens em array)
        ├── LuaI (interpretador lua)
        ├── Math
        └── DefaultComponents
── Game
    ├── -Engine (linka ao lib no runtime)
    ├── injeta codigo lua no runtime
    └── tem todo seu conteúdo tranformado em valores simplificados para serem lidos serialmente