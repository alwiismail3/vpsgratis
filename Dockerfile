FROM ubuntu:22.04
ENV DEBIAN_FRONTEND=noninteractive

RUN apt update && apt install -y --no-install-recommends \
    openssh-server curl wget unzip && rm -rf /var/lib/apt/lists/*

# Pasang Ngrok
RUN curl -s https://ngrok.com/downloads/v3.10.1/ngrok-v3.10.1-linux-amd64.zip -o ngrok.zip \
    && unzip ngrok.zip -d /usr/local/bin/ && rm ngrok.zip

# Konfigurasi SSH
RUN mkdir /var/run/sshd
RUN echo 'root:123456' | chpasswd
RUN sed -i 's/PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config
RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

EXPOSE 22

CMD /usr/sbin/sshd -D & ngrok tcp 22 --authtoken ${NGROK_TOKEN} --region ap

