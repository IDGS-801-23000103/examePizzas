from flask import Flask, render_template, request, redirect, flash, url_for, session
from config import Config
from models import db, Pedido, DetallePedido
import datetime

app = Flask(__name__)
app.config.from_object(Config)

db.init_app(app)

# carrito temporal
carrito = []


@app.route("/", methods=["GET", "POST"])
def index():

    global carrito

    # recuperar datos del cliente sin borrarlos
    nombre = session.get("nombre", "")
    direccion = session.get("direccion", "")
    telefono = session.get("telefono", "")

    if request.method == "POST":

        accion = request.form.get("accion")

        nombre = request.form.get("nombre")
        direccion = request.form.get("direccion")
        telefono = request.form.get("telefono")

        # guardar datos del cliente en session
        session["nombre"] = nombre
        session["direccion"] = direccion
        session["telefono"] = telefono

        tamano = request.form.get("tamano")
        ingredientes = request.form.getlist("ingredientes")
        cantidad = int(request.form.get("cantidad_pizzas"))

        precios = {
            "Chica": 40,
            "Mediana": 80,
            "Grande": 120
        }

        precio_tamano = precios.get(tamano, 0)
        precio_ingredientes = len(ingredientes) * 10

        subtotal = (precio_tamano + precio_ingredientes) * cantidad

        pizza = {
            "tamano": tamano,
            "ingredientes": ", ".join(ingredientes),
            "cantidad": cantidad,
            "subtotal": subtotal
        }

        # AGREGAR PIZZA
        if accion == "agregar":

            carrito.append(pizza)

            flash("🍕 Pizza agregada")

        # TERMINAR PEDIDO
        elif accion == "terminar":

            if len(carrito) == 0:
                flash("Debes agregar una pizza primero")
                return redirect("/")

            total = sum(p["subtotal"] for p in carrito)

            pedido = Pedido(
                nombre_cliente=nombre,
                direccion=direccion,
                telefono=telefono,
                total=total
            )

            db.session.add(pedido)
            db.session.commit()

            for p in carrito:

                detalle = DetallePedido(
                    pedido_id=pedido.id,
                    tamano=p["tamano"],
                    ingredientes=p["ingredientes"],
                    cantidad=p["cantidad"],
                    subtotal=p["subtotal"]
                )

                db.session.add(detalle)

            db.session.commit()

            carrito = []

            # limpiar datos del cliente
            session.pop("nombre", None)
            session.pop("direccion", None)
            session.pop("telefono", None)

            flash("🧾 Pedido guardado correctamente")

            return redirect("/ventas")

    total_carrito = sum(p["subtotal"] for p in carrito)

    pizza_editar = session.pop("pizza_editar", None)

    return render_template(
        "index.html",
        carrito=carrito,
        total=total_carrito,
        nombre=nombre,
        direccion=direccion,
        telefono=telefono,
        pizza_editar=pizza_editar
    )


# VER VENTAS
@app.route("/ventas")
def ventas():

    pedidos = Pedido.query.order_by(Pedido.fecha.desc()).all()

    return render_template("ventas.html", pedidos=pedidos)


# VER DETALLE
@app.route("/detalle/<int:id>")
def detalle(id):

    pedido = Pedido.query.get_or_404(id)
    detalles = DetallePedido.query.filter_by(pedido_id=id).all()

    return render_template("detalle.html", pedido=pedido, detalles=detalles)




@app.route("/eliminar/<int:index>")
def eliminar(index):

    global carrito

    if index < len(carrito):
        carrito.pop(index)
        flash("Pizza eliminada")

    return redirect("/")

@app.route("/editar/<int:index>")
def editar(index):

    global carrito

    if index < len(carrito):

        pizza = carrito[index]

        session["pizza_editar"] = pizza

        # guardar datos del cliente
        session["nombre"] = request.args.get("nombre")
        session["direccion"] = request.args.get("direccion")
        session["telefono"] = request.args.get("telefono")

        carrito.pop(index)

        flash("✏️ Edita la pizza y vuelve a agregarla")

    return redirect("/")

@app.route("/consultas")
def consultas():

    dia = request.args.get("dia_semana")
    mes = request.args.get("mes")
    anio = request.args.get("anio")

    query = Pedido.query

    if dia:
        query = query.filter(db.func.dayname(Pedido.fecha) == dia)

    if mes:
        query = query.filter(db.extract("month", Pedido.fecha) == mes)

    if anio:
        query = query.filter(db.extract("year", Pedido.fecha) == anio)

    pedidos = query.all()

    total = sum(p.total for p in pedidos)

    return render_template(
        "consultas.html",
        pedidos=pedidos,
        total=total
    )

if __name__ == "__main__":
    app.run(debug=True)