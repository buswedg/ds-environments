FROM jupyter/all-spark-notebook:latest

ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

USER root

RUN mkdir -p /home/all-spark-notebook/working

WORKDIR /home/all-spark-notebook/working

COPY requirements.txt /home/all-spark-notebook

RUN pip install --no-cache-dir -r /home/all-spark-notebook/requirements.txt
