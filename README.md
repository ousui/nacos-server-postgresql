# Postgresql DataSource for Nacos

## Quick start

use like docker nacos-server.

but add the env / env-file for your container runtime.

```env
DB_HOST=${your-pg-host}
DB_PORT=${your-pg-port}
DB_USERNAME=${your-pg-username}
DB_PASSWORD=${your-pg-password}
```

## change for nacos application

```properties

db.num=${DB_NUM:1}
db.url.0=jdbc:postgresql://${DB_HOST:localhost}:${DB_PORT:5432}/${DB_NAME:nacos}?currentSchema=${DB_SCHEMA:public}&characterEncoding=${DB_ENCODING:UTF-8}&serverTimezone=${DB_TIMEZONE:Asia/Shanghai}&${DB_PARAM:ApplicationName=nacos_java&tcpKeepAlive=true&reWriteBatchedInserts=true}
db.user.0=${DB_USERNAME:nacos}
db.password.0=${DB_PASSWORD:nacos}

# ...

### new config for database
db.pool.config.driverClassName=org.postgresql.Driver
db.pool.config.connectionTestQuery=SELECT 1

```

## Env list

| name              | env           | required | default                                                                   |
|-------------------|---------------|----------|---------------------------------------------------------------------------|
| database username | `DB_USERNAME` | false    | nacos                                                                     |
| database timezone | `DB_TIMEZONE` | false    | Asia/Shanghai                                                             |
| database schema   | `DB_SCHEMA`   | false    | public                                                                    |
| database port     | `DB_PORT`     | false    | 5432                                                                      |
| database password | `DB_PASSWORD` | false    | nacos                                                                     |
| database param    | `DB_PARAM`    | false    | `ApplicationName=nacos_java&tcpKeepAlive=true&reWriteBatchedInserts=true` |
| database name     | `DB_NAME`     | false    | nacos                                                                     |
| database host     | `DB_HOST`     | false    | localhost                                                                 |
| database encoding | `DB_ENCODING` | false    | UTF-8                                                                     |
