FROM debian:bookworm

RUN apt-get update && apt-get install -y mariadb-server mariadb-client && rm -rf /var/lib/apt/lists/*

# Overwrite Debian default configuration file
COPY conf/maria.cnf /etc/mysql/mariadb.conf.d/50-server.cnf
COPY conf/maria.cnf /etc/mysql/my.cnf

COPY tools/init_db.sh /init_db.sh
RUN chmod +x /init_db.sh

RUN mkdir -p /run/mysqld && chown -R mysql:mysql /run/mysqld

EXPOSE 3306

ENTRYPOINT ["/init_db.sh"]
