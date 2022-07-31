FROM continuumio/miniconda3:latest

ADD ./docker/environment.yml /

RUN conda update -n base conda -y && conda env update