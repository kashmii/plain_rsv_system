FROM ruby:3.3
WORKDIR /app
RUN apt-get update -y && apt-get install -y build-essential libpq-dev \
  && rm -rf /var/lib/apt/lists/*
# COPY Gemfile Gemfile.lock ./
COPY Gemfile* ./
RUN bundle install
COPY . .
CMD ["bundle","exec","puma","-C","config/puma.rb"]
