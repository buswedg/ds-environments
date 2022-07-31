FROM continuumio/miniconda3:latest

ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

USER root

RUN apt-get update

RUN mkdir -p /home/miniconda3

WORKDIR /home/miniconda3

ADD requirements.txt /home/miniconda3

RUN pip install --no-cache-dir -r requirements.txt

ADD ./docker/environment.yml .

RUN conda update -n base conda -y && conda env update

EXPOSE 8888

CMD ["jupyter", "lab", "--no-browser", "--allow-root"]