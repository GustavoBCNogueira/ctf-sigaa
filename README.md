# CTF SIGAA — execução com Docker

Este README descreve como baixar e iniciar a imagem `gustavobnog/ctf-sigaa:1.0` em ambiente local.

> **Uso de laboratório:** a imagem contém serviços vulneráveis e um binário SUID. Mantenha-a em uma rede isolada e não a publique na Internet.

## Estado da imagem `1.0`

Metadados consultados no Docker Hub em 12/11/2026:

- Plataforma: `linux/amd64`.
- Digest da tag: `sha256:2972e84897d66512119b8f876a2f25dd78db6aca72a56700dc5ca5c5aa83e7b8`.
- Portas declaradas: `22/tcp` (SSH) e `80/tcp` (HTTP).
- Entrypoint: `/entrypoint.sh`. Ele inicializa o MariaDB na primeira inicialização e depois inicia `supervisord`, que mantém MariaDB, Apache e SSH.
- O usuário do container não está definido na configuração da imagem; portanto, o processo inicial roda como `root` dentro do container.

**A tag atual não contém uma versão funcional do desafio descrito.** A inspeção estática das camadas encontrou `login/index.php`, `sigaa_legacy/config.php`, `sigaa_legacy/index.php`, `sigaa_legacy/matriculas.php`, `init.sql` e `/etc/ssh/sshd_config` com 0 bytes. A imagem inclui o binário `/usr/local/bin/aprova_aluno` e os arquivos de flags, mas as páginas e os dados do banco necessários à cadeia não estão preenchidos. A senha `matriculaUnB2026` consta no material do projeto, mas não foi possível validar o login SSH contra esta imagem.

O repositório GitHub indicado retornou 404 durante a consulta. O Docker Engine não está instalado neste ambiente; os comandos abaixo foram conferidos contra o manifesto e as camadas da imagem, mas não foram executados aqui.

## Requisitos

- Docker Engine ou Docker Desktop com suporte a imagens Linux.
- Em hosts ARM, emulação para `linux/amd64` pode ser necessária; essa configuração não foi testada.

## Baixar e conferir a imagem

```sh
docker pull gustavobnog/ctf-sigaa:1.0
docker image inspect --format 'SO/arquitetura={{.Os}}/{{.Architecture}} | usuário={{json .Config.User}} | entrypoint={{json .Config.Entrypoint}} | portas={{json .Config.ExposedPorts}}' gustavobnog/ctf-sigaa:1.0
```

Para obter exatamente o digest observado na consulta:

```sh
docker pull gustavobnog/ctf-sigaa@sha256:2972e84897d66512119b8f876a2f25dd78db6aca72a56700dc5ca5c5aa83e7b8
```

## Iniciar em loopback

Publique somente HTTP e SSH na interface local do host. Não publique a porta do MariaDB (`3306`): ela não é necessária para acessar o desafio.

```sh
docker run --detach --name ctf-sigaa --platform linux/amd64 --restart=no \
  --publish 127.0.0.1:8080:80/tcp \
  --publish 127.0.0.1:2222:22/tcp \
  gustavobnog/ctf-sigaa:1.0
```

No PowerShell, o mesmo comando pode ser escrito em uma linha:

```powershell
docker run --detach --name ctf-sigaa --platform linux/amd64 --restart=no -p 127.0.0.1:8080:80/tcp -p 127.0.0.1:2222:22/tcp gustavobnog/ctf-sigaa:1.0
```

Não acrescente `--privileged` nem monte `/var/run/docker.sock` no container.

## Acessar e acompanhar

- HTTP: [http://127.0.0.1:8080](http://127.0.0.1:8080)
- SSH: `ssh -p 2222 aluno.monitor@127.0.0.1`

A credencial planejada no material é `aluno.monitor` / `matriculaUnB2026`; ela não foi validada nesta tag. Como os arquivos PHP estão vazios, a página de login, o SIGAA legado e a SQLi não devem ser considerados funcionais.

```sh
docker ps --filter name=ctf-sigaa
docker port ctf-sigaa
docker logs --tail=100 ctf-sigaa
```

## Parar e remover o container

```sh
docker stop ctf-sigaa
docker rm ctf-sigaa
```

Os dados do MariaDB ficam na camada gravável do container. Ao removê-lo, esses dados são descartados; a execução acima não cria volume persistente.

## Isolamento e conformidade

- O exemplo publica apenas as portas `8080` e `2222` em `127.0.0.1`; não torna os serviços acessíveis por outras máquinas.
- Para um atacante em outra VM, use uma rede privada/host-only e publique as portas somente no endereço privado do host. Não use `0.0.0.0` em uma máquina conectada a uma rede pública.
- O comando não usa `--privileged`, não monta o socket do Docker e não publica a porta `3306`.
- A imagem inicia como `root` dentro do container e contém um executável SUID intencionalmente vulnerável. Use uma instalação descartável e mantenha o escopo isolado.
- O manifesto da imagem não define privilégios de host; eles dependem das opções dadas ao iniciar o container.

## Referências

- [Repositório informado](https://github.com/GustavoBCNogueira/ctf-sigaa)
- [Tags no Docker Hub](https://hub.docker.com/r/gustavobnog/ctf-sigaa/tags)
