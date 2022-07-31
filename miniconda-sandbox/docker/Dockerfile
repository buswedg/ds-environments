FROM continuumio/miniconda3:latest

ARG PASSW
ENV PASSW ${PASSW}

ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

USER root

RUN apt-get update && apt-get install -y openssh-server
RUN mkdir /var/run/sshd

RUN echo "root:$PASSW" | chpasswd
RUN sed -i "s/#Port 22/Port 2299/" /etc/ssh/sshd_config
RUN sed -i 's/\#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config
RUN sed 's@session\s*required\s*pam_loginuid.so@session optional pam_loginuid.so@g' -i /etc/pam.d/sshd

#RUN echo "export ENV_VAR=env_value" >> /etc/profile

RUN service ssh start

EXPOSE 8888

CMD ["/usr/sbin/sshd", "-D"]

WORKDIR /home/buswedg/miniconda-sandbox

ADD ./docker/environment.yml .

RUN conda update -n base conda -y && conda env update

EXPOSE 2299

CMD ["jupyter", "lab", "--no-browser", "--allow-root"]