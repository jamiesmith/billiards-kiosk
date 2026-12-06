# Local testing only — GitHub Pages builds and deploys independently via
# .github/workflows/jekyll.yml. This Dockerfile is not used in CI.

# --- Build stage ---
FROM ruby:3.4-slim AS build

WORKDIR /app

RUN apt-get update -qq \
    && apt-get install -y --no-install-recommends build-essential git \
    && rm -rf /var/lib/apt/lists/*

COPY Gemfile Gemfile.lock ./
RUN bundle install

COPY . .
RUN bundle exec jekyll build

# --- Serve stage ---
FROM nginx:alpine AS serve

COPY --from=build /app/_site /usr/share/nginx/html

EXPOSE 80
