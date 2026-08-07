FROM debian:bookworm

RUN		apt-get update && apt-get install -y  \ 
		mariadb-server \
		&& rm -rf /var/lib/apt/lists/*

COPY	conf/maria.cnf /etc/mysql/mariadb.conf.d/50-server.cnf
COPY	tools/init_db.sh /init_db.sh
RUN		chmod +x /init_db.sh

RUN		mkdir -p /run/mysqld && \
		chown -R mysql:mysql /run/mysqld

EXPOSE 3306

ENTRYPOINT ["/init_db.sh"]
