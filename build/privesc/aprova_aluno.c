#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int main(int argc, char *argv[]) {
    char id[32];

    printf("=== Sistema de Aprovacao Excepcional (uso restrito a coordenacao) ===\n");
    printf("Digite o ID do aluno a ser aprovado: ");

    if (fgets(id, sizeof(id), stdin) == NULL) {
        return 1;
    }
    id[strcspn(id, "\n")] = 0;

    printf("Processando aprovacao no log...\n");

    char cmd[128];
    snprintf(cmd, sizeof(cmd),
        "echo \"[LOG] Aluno ID %s aprovado manualmente pela coordenacao\" >> /var/log/notas.log",
        id);

    system(cmd);

    printf("Aprovacao registrada com sucesso.\n");
    return 0;
}