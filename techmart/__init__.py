# Enable compatibility with PyMySQL if mysqlclient is not available (e.g. on serverless Linux)
try:
    import pymysql
    pymysql.install_as_MySQLdb()
except ImportError:
    pass

# Enable full compatibility for MySQL 8.0.x on Windows
try:
    from django.db.backends.mysql.features import DatabaseFeatures
    DatabaseFeatures.minimum_database_version = (8, 0, 0)
except Exception:
    pass
