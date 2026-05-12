FROM alpine:latest

RUN apk update && apk add --no-cache openssh curl wget unzip

# Pasang Ngrok
RUN curl -s https://bin.equinox.io/c/bNyj1mQVY4c/ngrok-v3-stable-linux-amd64.tgz -o ngrok.tgz \
    && tar -xzf ngrok.tgz -C /usr/local/bin \
    && rm ngrok.tgz

# Konfigurasi SSH
RUN mkdir -p /var/run/sshd /root/.ssh
RUN echo 'root:123456' | chpasswd
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config
RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

EXPOSE 22

CMD sh -c "/usr/sbin/sshd -D & ngrok tcp 22 --authtoken ${NGROK_TOKEN} --region ap"
