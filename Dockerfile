FROM codercom/code-server:latest
USER root
RUN apt update -y 
RUN apt install -y elixir erlang-dev erlang-xmerl nodejs npm inotify-tools
RUN npm install n -g
RUN n stable
RUN apt purge -y nodejs npm

USER coder

RUN mix local.hex --force
RUN mix local.rebar --force
RUN mix archive.install hex phx_new 1.6.9 --force