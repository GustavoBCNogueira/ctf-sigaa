# ---------- STAGE 1: build do binário SUID ----------
FROM debian:bookworm-slim AS builder

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /build
COPY build/privesc/aprova_aluno.c build/privesc/Makefile ./
RUN make

# ---------- STAGE 2: embutir hash na imagem via esteganografia ----------
FROM debian:bookworm-slim AS stego

RUN apt-get update && apt-get install -y --no-install-recommends \
    steghide \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /stego
COPY build/web/login/assets/mural.jpg ./mural.jpg
# o arquivo secreto.txt NÃO é versionado puro no repo público;
# é gerado em build a partir de um ARG passado no momento da build
ARG PROF_HASH="professor.silva:a4b0b69109a4ed01021ac575e92f49a0"
RUN echo "${PROF_HASH}" > secreto.txt \
    && steghide embed -cf mural.jpg -ef secreto.txt -p "" -z 9


# ---------- STAGE 3: imagem final ----------
FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    apache2 php php-mysqli php-mysql \
    mariadb-server \
    openssh-server \
    sudo \
    python3 \
    vim \
    supervisor \
    && rm -rf /var/lib/apt/lists/*

# diretórios de runtime necessários para apache e mariadb
RUN mkdir -p /run/mysqld /var/run/apache2 /var/lock/apache2 \
    && chown -R mysql:mysql /run/mysqld \
    && chown -R www-data:www-data /var/run/apache2 /var/lock/apache2

RUN mkdir -p /var/run/apache2 /var/lock/apache2 \
    && chown -R www-data:www-data /var/run/apache2 /var/lock/apache2
# --- usuários do sistema ---
# usuário sem privilégios obtido via SQLi (senha setada via build arg/script)
ARG USER_PASS_HASH="\$6\$unb2026\$tLW9rn7/hP5bACUJVjMxXI0s3qH.ojWI0Ixx9h9sRvusIbghvLJ2YSEo17jho4r4Z867gQ3jYpAfU.eoFDpw00"
RUN useradd -m -s /bin/bash aluno.monitor \
    && usermod -p "${USER_PASS_HASH}" aluno.monitor \
    && echo "aluno.monitor ALL=(ALL) NOPASSWD: /usr/bin/vim" >> /etc/sudoers.d/aluno_monitor \
    && chmod 0440 /etc/sudoers.d/aluno_monitor

# --- binário SUID vulnerável ---
COPY --from=builder /build/aprova_aluno /usr/local/bin/aprova_aluno
RUN chown root:root /usr/local/bin/aprova_aluno \
    && chmod 4755 /usr/local/bin/aprova_aluno \
    && touch /var/log/notas.log \
    && chmod 666 /var/log/notas.log

# --- aplicação web ---
COPY build/web/login/ /var/www/html/login/
COPY build/web/sigaa_legacy/ /var/www/html/sigaa_legacy/
COPY --from=stego /stego/mural.jpg /var/www/html/login/assets/mural.jpg
COPY build/web/apache-vhost.conf /etc/apache2/sites-available/000-default.conf

# --- banco de dados ---
COPY build/mysql/init.sql /docker-entrypoint-initdb.d/init.sql

# --- ssh ---
COPY build/ssh/sshd_config /etc/ssh/sshd_config
RUN mkdir -p /run/sshd

# --- flags ---
COPY flags/prova.txt /home/aluno.monitor/prova.txt
RUN chown aluno.monitor:aluno.monitor /home/aluno.monitor/prova.txt \
    && chmod 600 /home/aluno.monitor/prova.txt
COPY flags/gabarito.txt /root/gabarito.txt
RUN chmod 600 /root/gabarito.txt

# --- orquestração de serviços (sem systemd) ---
COPY build/supervisord.conf /etc/supervisor/conf.d/supervisord.conf
COPY build/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 80 22

ENTRYPOINT ["/entrypoint.sh"]