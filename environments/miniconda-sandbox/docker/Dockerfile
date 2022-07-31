FROM continuumio/miniconda3:latest

ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

USER root

RUN apt-get update

RUN mkdir -p /home/miniconda-sandbox

WORKDIR /home/miniconda-sandbox

ADD requirements.txt /home/miniconda-sandbox

RUN pip install --no-cache-dir -r requirements.txt

ADD ./docker/environment.yml .

RUN conda update -n base conda -y && conda env update

EXPOSE 8888

CMD ["jupyter", "lab", "--no-browser", "--allow-root"]