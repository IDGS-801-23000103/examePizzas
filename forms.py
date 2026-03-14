from flask_wtf import FlaskForm
from wtforms import StringField, IntegerField, SelectField, SubmitField
from wtforms.validators import DataRequired


class PizzaForm(FlaskForm):

    nombre = StringField("Nombre del cliente", validators=[DataRequired()])
    direccion = StringField("Dirección")
    telefono = StringField("Teléfono")

    tamano = SelectField(
        "Tamaño",
        choices=[
            ("Chica", "Chica"),
            ("Mediana", "Mediana"),
            ("Grande", "Grande")
        ]
    )

    ingredientes = StringField("Ingredientes")
    cantidad = IntegerField("Cantidad")

    agregar = SubmitField("Agregar Pizza")
    terminar = SubmitField("Terminar Pedido")