FROM ruby:4.0.10-bookworm

WORKDIR /usr/src/app

COPY Gemfile Gemfile.lock ./
ENV BUNDLE_FROZEN=true
RUN gem install bundler && bundle install

COPY . ./
ENTRYPOINT [ "ruby", "./main.rb" ]
