import os
import pandas as pd

BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
INPUT_DIR = os.path.join(BASE_DIR, "data", "processed")
OUTPUT_FILE = os.path.join(BASE_DIR, "sql", "insert_data.sql")

tables = [
    "sucursal",
    "cliente",
    "cliente_miembro",
    "cliente_normal",
    "categoria_producto",
    "producto",
    "metodo_pago",
    "tiempo_venta",
    "factura",
    "detalle_factura"
]

def clean_value(value):
    if pd.isna(value):
        return "NULL"
    if isinstance(value, str):
        value = value.replace("'", "''")
        return f"'{value}'"
    return str(value)

with open(OUTPUT_FILE, "w", encoding="utf-8") as f:
    f.write("USE supermarket_sales_db;\n\n")
    f.write("SET FOREIGN_KEY_CHECKS = 0;\n\n")

    for table in tables:
        csv_path = os.path.join(INPUT_DIR, f"{table}.csv")
        df = pd.read_csv(csv_path)

        f.write(f"-- Inserts for {table}\n")

        for _, row in df.iterrows():
            columns = ", ".join(row.index)
            values = ", ".join(clean_value(value) for value in row.values)
            f.write(f"INSERT INTO {table} ({columns}) VALUES ({values});\n")

        f.write("\n")

    f.write("SET FOREIGN_KEY_CHECKS = 1;\n")

print("insert_data.sql creado correctamente.")