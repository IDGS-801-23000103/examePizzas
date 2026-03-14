class Config:
    SECRET_KEY = "pizzeria_secret"

    SQLALCHEMY_DATABASE_URI = "mysql+pymysql://root:root@localhost/examePizzas"
    SQLALCHEMY_TRACK_MODIFICATIONS = False