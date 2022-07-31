FROM jupyter/all-spark-notebook:latest

ARG PASSW
ENV PASSW ${PASSW}

ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

USER root

RUN mkdir -p /tmp/code

WORKDIR /tmp/code

COPY requirements.txt /tmp/code

RUN pip install --no-cache-dir -r requirements.txt

RUN apt-get update && apt-get install -y openssh-server
RUN mkdir /var/run/sshd

RUN echo "root:$PASSW" | chpasswd
RUN sed -i "s/#Port 22/Port 2299/" /etc/ssh/sshd_config
RUN sed -i 's/\#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config
RUN sed 's@session\s*required\s*pam_loginuid.so@session optional pam_loginuid.so@g' -i /etc/pam.d/sshd

#RUN echo "export ENV_VAR=env_value" >> /etc/profile

RUN service ssh start

EXPOSE 2299

CMD ["/usr/sbin/sshd", "-D"]