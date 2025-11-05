FROM ruby:3.3.1
RUN apt-get update -qq && apt-get install -y nodejs postgresql-client chromium chromium-driver libvips

WORKDIR /myapp
COPY Gemfile /myapp/Gemfile
COPY Gemfile.lock /myapp/Gemfile.lock
RUN bundle install

COPY entrypoint.sh /usr/bin/
RUN chmod +x /usr/bin/entrypoint.sh
ENTRYPOINT ["entrypoint.sh"]
EXPOSE 3002

CMD ["rails", "server", "-b", "0.0.0.0"]