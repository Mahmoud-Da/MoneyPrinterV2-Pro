FROM python:3.10-slim AS base

ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1
ENV PIP_NO_CACHE_DIR off
ENV PIP_DISABLE_PIP_VERSION_CHECK 1

RUN apt-get update && apt-get install -y build-essential rustc cargo

RUN pip install pipenv

WORKDIR /app

COPY Pipfile Pipfile.lock ./

RUN pipenv install --system --deploy --ignore-pipfile

FROM base AS final

WORKDIR /app

COPY . .

CMD ["tail", "-f", "/dev/null"]
