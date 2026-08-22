FROM debian:bullseye

RUN apt-get update -yqq && apt-get upgrade -yqq && \
	apt-get install --no-install-recommends -yqq vsftpd && \
	rm -rf /var/lib/apt/lists/*	

EXPOSE 21 21100-21110

COPY ./conf/vsftpd.cnf /etc/vsftpd.cnf
COPY ./tools/ftp_setup.sh /usr/local/bin/ftp_setup.sh

RUN mkdir -p /var/run/vsftpd/empty && \
    chmod +x /usr/local/bin/ftp_setup.sh

ENTRYPOINT ["/usr/local/bin/ftp_setup.sh"]
