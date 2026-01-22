module.exports = ({ env }) => ({
  defaultConnection: "dbDefault",
  connections: {
    dbDefault: {
      connector: "bookshelf",
      settings: {
        client: "mysql",
        host: env("DB_IP", process.env.MYSQL_HOST),
        port: env.int("DB_PORT", process.env.MYSQL_PORT || 3306),
        database: env("DB_NAME", process.env.MYSQL_DBNAME || "tinyengine_data_center"),
        username: env("DB_USER", process.env.MYSQL_USER || "root"),
        password: env("DB_PASSWORD", process.env.MYSQL_PASSWORD),
        ssl: env.bool("DATABASE_SSL", false),
      },
      options: {},
    },
  },
});
