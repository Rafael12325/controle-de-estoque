# Controle de Estoque (Windows)

Aplicacao Flask + SQLite ajustada para Windows. A interface web roda no navegador ou dentro de uma janela desktop (PyWebview/Qt) e pode ser empacotada como .exe ou instalador.

## Estrutura de pastas
- src/: codigo-fonte (Flask, PyWebview shell, models, templates e static).
- assets/: icones e logo do cliente (`customer_logo.png` opcional) reutilizados pelo app/instalador.
- dist/ControleEstoque.exe: executavel standalone gerado por `build_installer.bat`.
- installer/: scripts do Inno Setup (gera instalador com atalho no Desktop/Menu Iniciar).
- start_app.bat / start_desktop.bat: execucao rapida em modo navegador ou modo aplicativo.
- build_installer.bat: recompila o executavel portatil.

## Banco de dados e seeds
- O SQLite fica em `%USERPROFILE%\ControleEstoqueData\estoque.db` para persistir mesmo apos reinstalar.
- Para zerar os dados basta apagar esse arquivo (ou rodar `python src\db_init.py`).
- O seed cria so o usuario administrador (`admin` / `admin123`). Cadastre os demais usuarios pela pagina **Usuarios**.

## Logos e identidade visual
- Coloque `assets/customer_logo.png` (PNG 512x512 recomendado). Ele aparece no topo do sistema e pode ser trocado a qualquer momento.
- `assets/icon.ico` e usado pelo PyInstaller e pelo instalador do Inno Setup. Substitua se quiser outro icone para o executavel/atalho.

## Executar em qualquer PC Windows
1. Instale o Python 3.11+.
2. Abra o prompt na pasta do projeto e execute `start_app.bat` (modo navegador) ou `start_desktop.bat` (abre janela desktop). Ambos criam o venv automaticamente, instalam dependencias e inicializam o servidor.
3. Para distribuir sem depender do Python, rode `build_installer.bat` e execute `dist\ControleEstoque.exe` em qualquer maquina.

## Gerar instalador .exe (Inno Setup)
1. Gere antes o executavel portatil (`build_installer.bat`).
2. Abra `installer\ControleEstoque.iss` no Inno Setup Compiler.
3. Compile: o resultado `installer\ControleEstoque_Setup.exe` instala o app, cria atalho na area de trabalho e usa o icone de `assets/icon.ico`.

## Funcionalidades principais
- Cadastros de produtos, carros e usuarios (com permissoes de administrador).
- Movimentacoes ENTRADA/SAIDA/RETORNO com bloqueio de saldo negativo, auditoria e exportacao CSV/ZIP.
- Dashboard com valor total em estoque, alerta de minimo, media de gasto por carro, graficos (valor por produto e custo liquido por carro com filtro de datas) e ultimas movimentacoes.
- Calculadora de custo no formulario de produtos: informe o valor da nota e o tipo de unidade (unidade, caixa, litro ou quilo) para obter o custo unitario automaticamente.
- Relatorios/consultas com filtros por periodo, produto, carro, tipo, responsavel e botoes para limpar, exportar e limpar historico.
- Login com senha hash (bcrypt) e sessao Flask tradicional; rotas protegidas automaticamente.

## Testes rapidos sugeridos
1. Login com `admin/admin123` e altere a senha depois em Usuarios.
2. Cadastre produtos usando a calculadora de custo (ex.: caixa de 12, valor total 600 => custo unitario 50).
3. Cadastre carros, crie ENTRADA, SAIDA (carro destino) e RETORNO (carro origem). O sistema impede saldo negativo.
4. Confira o dashboard: valor total em estoque, produtos abaixo do minimo, graficos e media/total de gastos por carro usando filtros de data.
5. Na pagina Movimentacoes use os filtros, clique em Exportar (gera ZIP com estoque e movimentos filtrados) e em Limpar historico para zerar tudo.

## Observacoes
- APIs retornam sempre `{ ok, message, data }` para facilitar integracoes.
- Ajuste `SECRET_KEY` e `APP_VERSION` antes de distribuir.
- Para adicionar atualizador, defina `UPDATE_JSON_URL` (veja `desktop_app.py`).
- Use sempre ASCII simples nos cadastros para evitar problemas de encoding em relatorios CSV.
