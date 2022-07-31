FROM continuumio/miniconda3:latest

ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

ARG PASSW
ENV PASSW ${PASSW}

USER root

RUN apt-get update && apt-get install -y openssh-server
RUN mkdir /var/run/sshd

RUN echo "root:$PASSW" | chpasswd
RUN sed -i "s/#Port 22/Port 2299/" /etc/ssh/sshd_config
RUN sed -i 's/\#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config
RUN sed 's@session\s*required\s*pam_loginuid.so@session optional pam_loginuid.so@g' -i /etc/pam.d/sshd

#RUN echo "export ENV_VAR=env_value" >> /etc/profile

RUN service ssh start

EXPOSE 2299

RUN mkdir -p /home/miniconda-sandbox-ssh

WORKDIR /home/miniconda-sandbox-ssh

ADD requirements.txt /home/miniconda-sandbox-ssh

RUN pip install --no-cache-dir -r requirements.txt

ADD ./docker/environment.yml .

RUN conda update -n base conda -y && conda env update

EXPOSE 8888

ADD ./startup.sh .

RUN chmod +x ./startup.sh

CMD ["./startup.sh"]