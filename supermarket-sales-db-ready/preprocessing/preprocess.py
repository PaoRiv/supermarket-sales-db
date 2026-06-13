import os
import pandas as pd

BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RAW_CSV = os.path.join(BASE_DIR, "data", "supermarket_sales.csv")
OUTPUT_DIR = os.path.join(BASE_DIR, "data", "processed")

os.makedirs(OUTPUT_DIR, exist_ok=True)

df = pd.read_csv(RAW_CSV)
df.columns = df.columns.str.strip()

sucursal = df[["Branch", "City"]].drop_duplicates().reset_index(drop=True)
sucursal["id_sucursal"] = sucursal.index + 1
sucursal["nombre_sucursal"] = "Sucursal " + sucursal["Branch"].astype(str)
sucursal = sucursal[["id_sucursal", "Branch", "nombre_sucursal", "City"]]
sucursal.columns = ["id_sucursal", "codigo_sucursal", "nombre_sucursal", "ciudad"]
sucursal.to_csv(os.path.join(OUTPUT_DIR, "sucursal.csv"), index=False)

metodo_pago = df[["Payment"]].drop_duplicates().reset_index(drop=True)
metodo_pago["id_pago"] = metodo_pago.index + 1
metodo_pago = metodo_pago[["id_pago", "Payment"]]
metodo_pago.columns = ["id_pago", "nombre_pago"]
metodo_pago.to_csv(os.path.join(OUTPUT_DIR, "metodo_pago.csv"), index=False)

categoria = df[["Product line"]].drop_duplicates().reset_index(drop=True)
categoria["id_categoria"] = categoria.index + 1
categoria["descripcion"] = "Categoria de producto: " + categoria["Product line"].astype(str)
categoria = categoria[["id_categoria", "Product line", "descripcion"]]
categoria.columns = ["id_categoria", "nombre_categoria", "descripcion"]
categoria.to_csv(os.path.join(OUTPUT_DIR, "categoria_producto.csv"), index=False)

producto = df[["Product line", "Unit price"]].drop_duplicates().reset_index(drop=True)
producto["id_producto"] = producto.index + 1
producto["nombre_producto"] = "Producto " + producto["id_producto"].astype(str)
producto = producto.merge(categoria, left_on="Product line", right_on="nombre_categoria", how="left")
producto = producto[["id_producto", "nombre_producto", "id_categoria", "Unit price"]]
producto.columns = ["id_producto", "nombre_producto", "id_categoria", "precio_unitario"]
producto.to_csv(os.path.join(OUTPUT_DIR, "producto.csv"), index=False)

cliente = df[["Customer type", "Gender"]].drop_duplicates().reset_index(drop=True)
cliente["id_cliente"] = cliente.index + 1
cliente = cliente[["id_cliente", "Customer type", "Gender"]]
cliente.columns = ["id_cliente", "tipo_cliente", "genero"]
cliente[["id_cliente", "genero"]].to_csv(os.path.join(OUTPUT_DIR, "cliente.csv"), index=False)

cliente_miembro = cliente[cliente["tipo_cliente"] == "Member"][["id_cliente"]].copy()
cliente_miembro["puntos_acumulados"] = 0
cliente_miembro.to_csv(os.path.join(OUTPUT_DIR, "cliente_miembro.csv"), index=False)

cliente_normal = cliente[cliente["tipo_cliente"] == "Normal"][["id_cliente"]].copy()
cliente_normal.to_csv(os.path.join(OUTPUT_DIR, "cliente_normal.csv"), index=False)

df["Date"] = pd.to_datetime(df["Date"])
tiempo = df[["Date", "Time"]].drop_duplicates().reset_index(drop=True)
tiempo["id_tiempo"] = tiempo.index + 1
tiempo["dia"] = tiempo["Date"].dt.day
tiempo["mes"] = tiempo["Date"].dt.month
tiempo["anio"] = tiempo["Date"].dt.year

def obtener_parte_dia(hora):
    h = int(str(hora).split(":")[0])
    if h < 12:
        return "Morning"
    if h < 18:
        return "Afternoon"
    return "Evening"

tiempo["parte_dia"] = tiempo["Time"].apply(obtener_parte_dia)
tiempo_export = tiempo[["id_tiempo", "Date", "Time", "dia", "mes", "anio", "parte_dia"]]
tiempo_export.columns = ["id_tiempo", "fecha", "hora", "dia", "mes", "anio", "parte_dia"]
tiempo_export.to_csv(os.path.join(OUTPUT_DIR, "tiempo_venta.csv"), index=False)

df_work = df.merge(sucursal, left_on=["Branch", "City"], right_on=["codigo_sucursal", "ciudad"], how="left")
df_work = df_work.merge(metodo_pago, left_on="Payment", right_on="nombre_pago", how="left")
df_work = df_work.merge(cliente, left_on=["Customer type", "Gender"], right_on=["tipo_cliente", "genero"], how="left")
df_work = df_work.merge(tiempo, left_on=["Date", "Time"], right_on=["Date", "Time"], how="left")

factura = df_work[[
    "Invoice ID",
    "id_sucursal",
    "id_cliente",
    "id_pago",
    "id_tiempo",
    "cogs",
    "Tax 5%",
    "Sales",
    "gross income",
    "Rating"
]].copy()

factura["subtotal"] = factura["cogs"]

factura = factura[[
    "Invoice ID",
    "id_sucursal",
    "id_cliente",
    "id_pago",
    "id_tiempo",
    "subtotal",
    "Tax 5%",
    "Sales",
    "cogs",
    "gross income",
    "Rating"
]]

factura.columns = [
    "id_factura",
    "id_sucursal",
    "id_cliente",
    "id_pago",
    "id_tiempo",
    "subtotal",
    "impuesto",
    "total",
    "cogs",
    "gross_income",
    "rating"
]

factura.to_csv(os.path.join(OUTPUT_DIR, "factura.csv"), index=False)

producto_merge = producto.merge(
    categoria,
    on="id_categoria",
    how="left"
)

df_work = df_work.merge(
    producto_merge,
    left_on=["Product line", "Unit price"],
    right_on=["nombre_categoria", "precio_unitario"],
    how="left"
)

detalle = df_work[[
    "Invoice ID",
    "id_producto",
    "Quantity",
    "Unit price",
    "Tax 5%",
    "Sales"
]].copy()

detalle["subtotal_linea"] = detalle["Quantity"] * detalle["Unit price"]
detalle["impuesto_linea"] = detalle["Tax 5%"]
detalle["total_linea"] = detalle["Sales"]

detalle = detalle[[
    "Invoice ID",
    "id_producto",
    "Quantity",
    "Unit price",
    "subtotal_linea",
    "impuesto_linea",
    "total_linea"
]]

detalle.columns = [
    "id_factura",
    "id_producto",
    "cantidad",
    "precio_unitario",
    "subtotal_linea",
    "impuesto_linea",
    "total_linea"
]

detalle.to_csv(os.path.join(OUTPUT_DIR, "detalle_factura.csv"), index=False)

print("Todos los CSV normalizados fueron creados correctamente.")