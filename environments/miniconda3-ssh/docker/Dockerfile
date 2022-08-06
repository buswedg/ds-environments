FROM continuumio/miniconda3:latest

ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

ARG PASSW
ENV PASSW ${PASSW}

USER root

RUN apt-get update && apt-get install -y openssh-server net-tools iputils-ping
RUN mkdir /var/run/sshd

RUN echo "root:$PASSW" | chpasswd
RUN sed -i "s/#Port 22/Port 2299/" /etc/ssh/sshd_config
RUN sed -i 's/\#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config
RUN sed 's@session\s*required\s*pam_loginuid.so@session optional pam_loginuid.so@g' -i /etc/pam.d/sshd

#RUN echo "export ENV_VAR=env_value" >> /etc/profile

RUN service ssh start

EXPOSE 2299

RUN mkdir -p /home/miniconda3-ssh/working

WORKDIR /home/miniconda3-ssh/working

COPY requirements.txt /home/miniconda3-ssh
RUN pip install --no-cache-dir -r /home/miniconda3-ssh/requirements.txt

COPY ./docker/environment.yml /home/miniconda3-ssh
RUN conda update -n base conda -y && conda env update --file /home/miniconda3-ssh/environment.yml

EXPOSE 8888

COPY startup.sh /home/miniconda3-ssh
RUN chmod +x /home/miniconda3-ssh/startup.sh
ENTRYPOINT ["sh", "-c", "/home/miniconda3-ssh/startup.sh"]