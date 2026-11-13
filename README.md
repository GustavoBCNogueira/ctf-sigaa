# CTF SIGAA — execução local

Este guia explica apenas como iniciar o ambiente para jogar localmente. Não inclui soluções, credenciais, flags nem etapas do desafio.

## Requisitos

- Docker Desktop ou Docker Engine ativo, configurado para containers Linux.
- A imagem `gustavobnog/ctf-sigaa:1.0`, baixada do Docker Hub ou fornecida como arquivo `.tar`.

## Obter a imagem

Baixando do Docker Hub:

```sh
docker pull gustavobnog/ctf-sigaa:1.0
```

Se você recebeu a imagem como arquivo `.tar`, carregue-a localmente:

```sh
docker load --input ctf-sigaa.tar
docker image ls
```

Use a referência exibida por `docker image ls` no lugar de `gustavobnog/ctf-sigaa:1.0` nos comandos seguintes, se ela for diferente.

## Iniciar o desafio

O exemplo abaixo disponibiliza o site em `http://127.0.0.1:8080` e o SSH na porta local `2222`. As portas ficam acessíveis somente no próprio computador.

```sh
docker run --detach --name sigaa-ctf --platform linux/amd64 --restart=no \
  --publish 127.0.0.1:8080:80/tcp \
  --publish 127.0.0.1:2222:22/tcp \
  gustavobnog/ctf-sigaa:1.0
```

No PowerShell, use o comando em uma linha:

```powershell
docker run --detach --name sigaa-ctf --platform linux/amd64 --restart=no -p 127.0.0.1:8080:80/tcp -p 127.0.0.1:2222:22/tcp gustavobnog/ctf-sigaa:1.0
```

Abra [http://127.0.0.1:8080](http://127.0.0.1:8080) no navegador. Quando obtiver uma conta durante o CTF, conecte-se ao SSH pela porta local `2222`, substituindo `USUARIO` pelo nome de usuário encontrado:

```sh
ssh -p 2222 USUARIO@127.0.0.1
```

Não adicione `--privileged` nem monte o socket do Docker no container.

## Verificar e acompanhar

```sh
docker ps --filter name=sigaa-ctf
docker logs --follow sigaa-ctf
```

Para sair do acompanhamento dos logs, pressione `Ctrl+C`; isso não encerra o container.

## Encerrar

```sh
docker stop sigaa-ctf
docker rm sigaa-ctf
```

Remover o container descarta os dados criados durante aquela execução.

## Problemas comuns

- **A porta já está em uso:** troque a porta local antes dos dois-pontos. Por exemplo, `127.0.0.1:8081:80/tcp` e `127.0.0.1:2223:22/tcp`; acesse então a porta HTTP `8081` e use `2223` no SSH.
- **Nome `sigaa-ctf` já existe:** encerre e remova o container anterior ou escolha outro valor para `--name`.
- **Outra máquina ou VM precisa acessar o desafio:** use uma rede privada/host-only e o endereço privado do host. Não publique as portas em uma interface de rede pública.
- **Host ARM:** a opção `--platform linux/amd64` pode exigir emulação configurada no Docker.
