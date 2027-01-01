# Snake Game em Assembly x86-64

Escrito em Assembly (NASM x86-64) com SDL2. Desenvolvi esse projeto para estudar programação de baixo nível: memória, registradores, convenção de chamada e uso de uma biblioteca em C a partir do Assembly.

> E sendo sincero, porque sou fascinado por essa área e pelo Assembly em si.

<img src="./img/snake-game-teste.gif" width="400">

---

## Controles

| Tecla                    | Ação               |
| ------------------------ | ------------------ |
| Setas                    | mudar a direção    |
| `P`                      | pausar e continuar |
| `Esc` ou fechar a janela | sair               |

## Regras

- a partida termina ao bater na parede ou no próprio corpo
- cada fruta aumenta a cobra em um segmento
- a comida nunca nasce sobre a cobra
- não é possível inverter a direção de uma vez
- ao preencher todo o tabuleiro, a partida termina

---

## Como executar

### Requisitos

- Linux x86-64 (também funciona no WSL com interface gráfica)
- NASM, GCC, Make e SDL2

No Ubuntu:

```bash
sudo apt install build-essential nasm libsdl2-dev
```

### Comandos

| Comando         | O que faz                                       |
| --------------- | ----------------------------------------------- |
| `make`          | compila o jogo                                  |
| `make run`      | compila e executa                               |
| `make test`     | testa as regras do jogo                         |
| `make test-sdl` | confere as constantes da SDL usadas no Assembly |
| `make clean`    | remove os arquivos gerados                      |

---

## Estrutura

```text
snake-game-c-asm
├── src/
│   ├── main.asm         # janela e loop principal
│   ├── input.asm        # teclado
│   ├── render.asm       # desenho
│   ├── game.asm         # regras de cada passo
│   ├── snake.asm        # movimento e crescimento
│   ├── food.asm         # sorteio e consumo da comida
│   ├── collision.asm    # parede e corpo
│   └── state.asm        # estado do jogo
├── include/
│   ├── state.inc        # layout do estado (Assembly)
│   ├── view.inc         # medidas da janela
│   ├── sdl.inc          # constantes da SDL
│   ├── constants.h      # layout do estado (testes)
│   └── snake.h          # funções testadas
├── tests/
│   ├── test_logic.c     # testes das regras
│   ├── test_sdl.c       # conferência das constantes
│   └── sdl_values.asm   # exporta as constantes do sdl.inc
└── Makefile
```

---

## Evolução do projeto

A primeira versão tinha a interface e o loop em C, migração para Assembly foi feita aos poucos:

1. organização do build e testes das regras
2. correção de bugs
3. refatoração para melhorar a leitura
4. separação da interface em arquivos
5. migração de um arquivo por vez, testando cada um

---

## Próximas melhorias

- mostrar a tela de fim de jogo e permitir reiniciar
- exibir a pontuação
- ignorar a repetição de tecla na pausa
- rodar os testes em CI
- multiplayer local: duas cobras no mesmo teclado (WASD e setas), em que vence a maior pontuação

---

## Desafio: multiplayer em rede

Permitir que dois jogadores na mesma rede joguem juntos, cada um em seu computador. Depende do multiplayer local e envolve:

- comunicação por sockets a partir do Assembly
- um computador como host, responsável pelas regras
- protocolo para enviar teclas e estado
- tratamento de atraso, perda de pacotes e desconexão
