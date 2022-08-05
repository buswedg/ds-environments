FROM continuumio/miniconda3:latest

ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

USER root

RUN mkdir -p /home/miniconda3/working

WORKDIR /home/miniconda3/working

COPY requirements.txt /home/miniconda3

RUN pip install --no-cache-dir -r /home/miniconda3/requirements.txt

COPY ./docker/environment.yml /home/miniconda3

RUN conda update -n base conda -y && conda env update --file /home/miniconda3/requirements.txt

EXPOSE 8888

CMD ["jupyter", "lab", "--no-browser", "--allow-root"]