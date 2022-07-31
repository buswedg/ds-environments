FROM continuumio/miniconda3:latest

ADD ./docker/conda-env.yml /

RUN conda update -n base conda -y && conda env update