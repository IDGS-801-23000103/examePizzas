from flask_sqlalchemy import SQLAlchemy
import datetime

db = SQLAlchemy()


class Pedido(db.Model):
    __tablename__ = "pedidos"

    id = db.Column(db.Integer, primary_key=True)
    nombre_cliente = db.Column(db.String(100))
    direccion = db.Column(db.String(200))
    telefono = db.Column(db.String(20))
    fecha = db.Column(db.DateTime, default=datetime.datetime.now)
    total = db.Column(db.Float)

    detalles = db.relationship("DetallePedido", backref="pedido")


class DetallePedido(db.Model):
    __tablename__ = "detalle_pedido"

    id = db.Column(db.Integer, primary_key=True)
    pedido_id = db.Column(db.Integer, db.ForeignKey("pedidos.id"))
    tamano = db.Column(db.String(50))
    ingredientes = db.Column(db.String(200))
    cantidad = db.Column(db.Integer)
    subtotal = db.Column(db.Float)