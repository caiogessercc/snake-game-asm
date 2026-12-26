#ifndef INPUT_H
#define INPUT_H

#include <stdbool.h>

/**
 * Consome todos os eventos pendentes e repassa os comandos ao jogo.
 *
 * @return false se o jogador pediu para sair (Esc ou fechar a janela).
 */
bool input_handle_events(void);

#endif
