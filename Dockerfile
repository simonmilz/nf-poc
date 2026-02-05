FROM ubuntu:20.04

ARG DEBIAN_FRONTEND=noninteractive

# Initial Ubuntu setup
RUN apt update \
	&& apt install -y ca-certificates gnupg wget curl git gzip zip sshpass jq nano neovim dumb-init \
	&& apt-key update \
	&& rm -rf /var/lib/apt/lists/*

# Perforce
RUN wget https://package.perforce.com/perforce.pubkey \
	&& gpg --with-fingerprint perforce.pubkey \
	&& wget -qO - https://package.perforce.com/perforce.pubkey | apt-key add - \
	&& echo deb http://package.perforce.com/apt/ubuntu focal release > /etc/apt/sources.list.d/perforce.list \
	&& apt update \
	&& apt install -y helix-p4d \
	&& rm -rf /var/lib/apt/lists/*
