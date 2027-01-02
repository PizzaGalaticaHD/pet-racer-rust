<h1 align="center">🐾 Pet Racer em Rust</h1>

<p align="center">
  <img src="docs/imagens/destaque.jpg" width="100%" alt="O tubarão acelera com fogo no turbo por uma estrada de terra entre montanhas verdes, com minimapa, tempo de volta, item e velocímetro na tela">
</p>

<p align="center">
  <b>O jogo de corrida de bichos de 2002, reescrito para abrir e ficar bonito no Windows de hoje.</b>
</p>

<p align="center">
  <a href="https://github.com/PizzaGalaticaHD/pet-racer-rust/releases/latest/download/pet-racer-windows.zip"><img src="docs/imagens/baixar.svg" width="460" alt="Baixar para Windows"></a><br>
  <sub>É preciso ter o Pet Racer original instalado. <a href="#-como-instalar">Veja como instalar</a>.</sub>
</p>

<p align="center">
  <a href="#-como-instalar">Instalar</a> ·
  <a href="#-comandos">Comandos</a> ·
  <a href="#-campanha">Campanha</a> ·
  <a href="#-o-que-melhorou">O que melhorou</a> ·
  <a href="#-antes-e-depois">Antes e depois</a> ·
  <a href="#-perguntas-comuns">Perguntas</a> ·
  <a href="#-in-english">English</a>
</p>

> [!IMPORTANT]
> **Projeto de fã, não oficial e sem ligação com a Techland.** O nome Pet Racer, as marcas e a arte original são dos seus donos.
> Aqui não há nenhum arquivo do jogo de 2002: o programa lê as pistas, os animais e as músicas **da sua cópia instalada**.
> As fotos desta página mostram o jogo rodando e servem só para a comparação.

## 📥 Como instalar

**Antes de tudo:** instale o seu Pet Racer original. Sem ele, o jogo não abre.

### Jeito rápido

1. Abra o menu Iniciar, digite **PowerShell** e aperte Enter.
2. Copie a linha abaixo, cole na janela azul ou preta e aperte Enter:

   ```powershell
   iex (New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/PizzaGalaticaHD/pet-racer-rust/main/instalar.ps1')
   ```
3. Abra **Pet Racer em Rust** na área de trabalho.

O instalador procura o jogo original, baixa a última versão, confere se o arquivo chegou inteiro e cria os atalhos. Não pede
administrador e não muda configurações do Windows. Se não achar o jogo original, ele pergunta em que pasta está. Essa linha
executa um programa da internet: se quiser, [leia antes o que ele faz](instalar.ps1).

### Atualizações

O jogo avisa quando há versão nova: aparece **Atualizar** no menu inicial, com a lista do que mudou. Se você aceitar, ele
baixa, confere o arquivo e abre de novo já atualizado. Seu progresso continua, e nada é baixado sem a sua permissão.

Para isso, ao abrir nos menus, o jogo consulta esta página no GitHub. Ele não envia o seu nome nem o seu progresso. Sem
internet, funciona normalmente.

### Jeito manual

1. [Baixe o ZIP](https://github.com/PizzaGalaticaHD/pet-racer-rust/releases/latest/download/pet-racer-windows.zip).
2. Clique nele com o botão direito e escolha **Extrair tudo**.
3. Abra `pet-racer.exe`. Se aparecer o aviso de que ele não achou o jogo original, o `LEIA-ME.txt` ensina a indicar a pasta.

<details>
<summary><b>O Windows avisou que não reconhece o aplicativo. E agora?</b></summary>

<br>

Isso pode acontecer. O programa não tem assinatura digital, que é paga, e o Windows desconfia de programas novos e pouco
baixados. O aviso não quer dizer que achou um vírus, mas também não garante que o arquivo é bom.

Pese com calma: o código do programa não está publicado, então ninguém de fora pode conferi-lo. Só continue se você baixou
**desta página** e confia no projeto. Na dúvida, não execute.

Você pode conferir se o ZIP chegou inteiro e é igual ao publicado aqui. Isso não prova que ele é seguro. No PowerShell, na pasta em que ele está:

```powershell
Get-FileHash pet-racer-windows.zip
```

O resultado precisa ser igual ao `sha256` que aparece em `zip`, no arquivo
[versao.json](https://github.com/PizzaGalaticaHD/pet-racer-rust/releases/latest/download/versao.json). Maiúsculas e minúsculas não importam.
**Não desligue o antivírus nem a proteção do Windows para jogar.**

</details>

<details>
<summary><b>Como desinstalar</b></summary>

<br>

No menu Iniciar, abra **Desinstalar Pet Racer em Rust**. Se usou o ZIP, apague a pasta que extraiu. Nos dois casos, o seu
progresso continua em `Jogos Salvos\Pet Racer Rust`, e o jogo original não é tocado.

</details>

## 🎮 Comandos

| Tecla | O que faz |
|---|---|
| **Setas** ou **WASD** | Dirigir |
| **Espaço** ou **Ctrl** | Usar o item |
| **C** | Mudar a distância da câmera |
| **R** | Voltar à pista |
| **Enter** | Continuar depois da chegada |
| **Esc** | Pausar |

As teclas podem ser trocadas em **Definições → Comandos**. Nos menus valem o mouse, as setas, Enter e Esc.

## 🏆 Campanha

- **33 corridas** com o bicho que você escolher, do Touro ao Leão. Chegue entre os três primeiros para avançar; contra um chefe, só a vitória serve.
- **Oficina**: cada corrida paga um prêmio, que você gasta em motor, pneus, freio, amortecedor e turbo.
- **50, 100 ou 150cc**: a mais rápida abre quando você tem os 12 bichos. Vale também na corrida livre, com recordes separados.
- **História**: cada um dos 12 bichos tem a sua, com abertura, uma cena a cada terra nova e um final. Dá para pular e rever.

| Oficina | História |
|:---:|:---:|
| <img src="docs/imagens/campanha-oficina.jpg" alt="Oficina da campanha, com o carro da galinha, cinco peças, o nível e o preço de cada uma"> | <img src="docs/imagens/campanha-historia.jpg" alt="Cena da história da campanha, com legenda entre duas tarjas"> |

<img src="docs/imagens/campanha-turma.jpg" width="100%" alt="Os doze bichos falando, cada um em uma cena da história">

Jogava a Aventura da versão 1.0.0? Ela vira uma campanha na mesma pista, e as pistas que você já venceu rendem dinheiro.

## ✨ O que melhorou

- **Visual novo**, feito por código: pistas, grama, árvores, céu, água, luz e sombras. Prefere o antigo? Ele está em **Definições → Áudio Vídeo → Visual**.
- **Tela da corrida refeita**, com posição, volta, tempo e item fáceis de ler, e avisos de contagem, contramão, última volta e chegada.
- **Velocímetro e minimapa**, com cada bicho na sua cor.
- **Clima à sua escolha**: dia, entardecer ou noite com faróis, chuva com poças, névoa, nevasca nas pistas de neve e tempestade de areia no deserto.
- **Sensação de velocidade**: câmera que abre, riscos de vento, poeira e **fogo no turbo**.
- **Menus originais, mais nítidos**: o mesmo desenho de 2002, ampliado com bordas lisas.
- **Som novo por cima do original**: ronco do turbo, vento, pneu na água, trovões e areia.
- **Menu de pausa**, com as opções à mão.
- **Qualidade gráfica e escala da imagem** ajustáveis, de 50% a 150%, para computadores simples ou potentes, além de tela cheia e contador de FPS.

As melhorias visuais não mudam a física. A única exceção de clima é a chuva, que deixa a pista um pouco mais escorregadia para todos.

### Desempenho

Abrir uma pista ficou mais rápido: de **3,6 s para 2,3 s** em um notebook com Intel HD 620, a 1366x768.

## 📸 Antes e depois

O mesmo ponto da mesma corrida, no visual clássico e no novo. As duas fotos são deste projeto: por isso o velocímetro e o
minimapa, que não existiam em 2002, aparecem também no clássico.

| Visual clássico | Visual novo |
|:---:|:---:|
| <img src="docs/imagens/las1-classico.jpg" alt="Floresta no visual clássico: terra escura, morros lisos e céu azul forte"> | <img src="docs/imagens/las1-novo.jpg" alt="O mesmo ponto no visual novo: estrada clara com pedrinhas, grama, flores e montanhas ao fundo"> |
| <img src="docs/imagens/las2-classico.jpg" alt="Vila no visual clássico, com casas, presentes e chão verde-escuro"> | <img src="docs/imagens/las2-novo.jpg" alt="A mesma vila no visual novo, com estrada de terra, sombras e árvores"> |
| <img src="docs/imagens/deserto-classico.jpg" alt="Deserto no visual clássico, com dunas amarelas e sombras duras"> | <img src="docs/imagens/deserto-novo.jpg" alt="O mesmo deserto no visual novo, com areia clara, pedras e pirâmide ao fundo"> |
| <img src="docs/imagens/neve-classico.jpg" alt="Pista de neve no visual clássico, quase toda azul-escura"> | <img src="docs/imagens/neve-novo.jpg" alt="A mesma pista no visual novo, com neve branca, paredões e sombras"> |
| <img src="docs/imagens/tropico-classico.jpg" alt="Trópico no visual clássico, com estrada cinza e morros lisos"> | <img src="docs/imagens/tropico-novo.jpg" alt="O mesmo trópico no visual novo, com areia, palmeiras e ponte ao fundo"> |

### Tela da corrida

| Clássica | Nova |
|:---:|:---:|
| <img src="docs/imagens/tela-classico.jpg" alt="Tela clássica: volta e posição no alto e um pequeno ícone de turbo no canto"> | <img src="docs/imagens/tela-novo.jpg" alt="Tela nova: posição, volta e tempo em placas, e o turbo com nome e barra do tempo que resta"> |

### Menus

O mesmo desenho, ampliado. À esquerda, como ficava; à direita, com o filtro novo.

<img src="docs/imagens/menu-nitidez.jpg" width="100%" alt="Detalhe do título e do tubarão do menu: à esquerda com bordas borradas e serrilhadas, à direita com bordas firmes e lisas">

| Menu principal | Clima | Pausa |
|:---:|:---:|:---:|
| <img src="docs/imagens/menu-principal.jpg" alt="Menu principal original, com fundo xadrez verde e preto"> | <img src="docs/imagens/menu-clima.jpg" alt="Tela de clima, com horário, chuva, névoa e tempestade"> | <img src="docs/imagens/menu-pausa.jpg" alt="Menu de pausa: voltar ao jogo, opções, voltar ao menu e sair para o desktop"> |

### Clima

| | | |
|:---:|:---:|:---:|
| <img src="docs/imagens/clima-entardecer.jpg" alt="Corrida ao entardecer, com céu lilás e laranja e sombras longas"><br>Entardecer | <img src="docs/imagens/clima-noite.jpg" alt="Corrida à noite, com céu estrelado e faróis acesos na estrada"><br>Noite | <img src="docs/imagens/clima-chuva.jpg" alt="Corrida na chuva, com a pista molhada refletindo o céu"><br>Chuva |
| <img src="docs/imagens/clima-nevoa.jpg" alt="Corrida com névoa escondendo as montanhas do fundo"><br>Névoa | <img src="docs/imagens/clima-nevasca.jpg" alt="Nevasca forte em uma pista de gelo"><br>Nevasca | <img src="docs/imagens/clima-areia.jpg" alt="Tempestade de areia entre cactos no deserto"><br>Tempestade de areia |

### Turbo e chegada

| Turbo à noite | Chegada |
|:---:|:---:|
| <img src="docs/imagens/turbo-noite.jpg" alt="Carro com chamas do turbo iluminando a estrada à noite"> | <img src="docs/imagens/chegada.jpg" alt="Placa de chegada com o primeiro lugar e o tempo da prova"> |

### A turma toda

| Visual clássico | Visual novo |
|:---:|:---:|
| <img src="docs/imagens/pet-classico.jpg" alt="O leão e seu carro de perto, no visual clássico"> | <img src="docs/imagens/pet-novo.jpg" alt="O mesmo leão e seu carro, no visual novo"> |

<img src="docs/imagens/pets.jpg" width="100%" alt="Os doze bichos e seus carros na largada, no visual novo">

## 💻 Requisitos

- Windows 10 ou 11 de 64 bits.
- Placa de vídeo com DirectX 12. Sem ele, o programa tenta OpenGL. O desenvolvimento é feito em uma Intel HD 620, placa simples de notebook.
- O **Pet Racer original** instalado, com a pasta `Data`.

## 🚧 Situação do projeto

Já dá para jogar: as 16 pistas, nos dois sentidos, os 12 animais, os itens, a campanha, as corridas extras e os recordes.

Ainda **não** tem:

- dois jogadores na mesma tela;
- controle (joystick);
- os filmes de abertura e de fim;
- apagar um jogador pelo menu.

Achou um problema? [Conte aqui](https://github.com/PizzaGalaticaHD/pet-racer-rust/issues), dizendo a pista, o que aconteceu e qual é a sua placa de vídeo. Não envie arquivos do jogo original.

## ❓ Perguntas comuns

**Vocês enviam o jogo original?** Não. Ele pertence aos donos, e não podemos distribuí-lo nem indicar cópias.

**Apareceu "não achei o jogo em...".** O programa não encontrou o Pet Racer original no lugar de costume. Use o [jeito rápido](#jeito-rápido), que pergunta a pasta, ou siga o `LEIA-ME.txt`.

**Mexe no meu jogo original ou no progresso dele?** Não. O programa só lê os arquivos originais e guarda o progresso novo em outra pasta.

**Está lento.** Em **Definições → Áudio Vídeo**, baixe primeiro **Detalhes** e depois **Resoluções**. Valem a partir da próxima corrida ou na hora, como a tela avisa.

**Algum som não toca.** Os sons vêm da sua instalação. Se faltar um arquivo nela, esse som fica mudo ou usa um substituto.

**Funciona em Linux ou Mac?** Só o Windows foi testado.

**É pago?** Não. É um programa gratuito, feito por fã. Ele não dá a ninguém direitos sobre a arte ou as marcas originais, que são dos seus donos.

**Onde está o código-fonte?** Ele não está publicado; aqui ficam só o jogo pronto, o instalador e esta página.

## 🌍 In English

**Pet Racer in Rust** is an unofficial, fan-made rewrite of the 2002 kart racer Pet Racer, made so the game keeps running on
modern Windows. It adds a campaign with a garage, 50/100/150cc classes and a story for each of the 12 characters, new visuals (with a classic
option), a speedometer and minimap, weather, turbo flames, new sound effects, a pause menu and graphics settings. The interface is in Portuguese.

**You need your own installed copy of the original game.** No original files are included here, and the project is not affiliated
with Techland. The program is free; its source code is not published.
All trademarks and original art belong to their owners.

[Download for Windows](https://github.com/PizzaGalaticaHD/pet-racer-rust/releases/latest/download/pet-racer-windows.zip), extract it and run
`pet-racer.exe`. If the game is not in its default folder, pass `--dados "path\to\Data"`.
