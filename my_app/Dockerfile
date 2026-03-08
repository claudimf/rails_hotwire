FROM ruby:3.3.10

# Install dependencies
RUN apt-get update -qq && apt-get install -y \
  build-essential \
  libpq-dev \
  nodejs \
  npm \
  postgresql-client

# Create app directory
WORKDIR /app

# Install gems
COPY Gemfile Gemfile.lock ./
RUN bundle install

# Install JS deps
# COPY package.json ./
# RUN npm install

# Copy app
COPY . .

# Expose Rails port
EXPOSE 3000

CMD ["bin/rails", "server", "-b", "0.0.0.0"]