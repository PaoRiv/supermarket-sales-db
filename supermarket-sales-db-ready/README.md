# Supermarket Sales Database System

Proyecto final para COMP4018 - Sistemas de Bases de Datos.

## Descripción

Este proyecto implementa una base de datos normalizada para administrar y analizar ventas de supermercado usando el dataset **Supermarket Sales** de Kaggle.

Dataset: https://www.kaggle.com/datasets/aungpyaeap/supermarket-sales

## Requisitos cumplidos

- Mínimo 8 entidades.
- Mínimo 6 relaciones.
- Herencia: `cliente` se especializa en `cliente_miembro` y `cliente_normal`.
- Herencia total y disjunta.
- Modelo relacional con claves primarias y foráneas.
- Restricciones de integridad.
- Triggers.
- Preprocesamiento del CSV.
- Generación de SQL para insertar datos.
- Aplicación web en PHP.
- Consultas SQL: JOIN, GROUP BY, HAVING, subconsulta y RANK().

## Estructura

```text
data/
preprocessing/
sql/
web/
diagrams/
presentation/
```

## Instrucciones

1. Descarga el dataset de Kaggle y coloca el CSV en:

```text
data/supermarket_sales.csv
```

2. Instala pandas:

```bash
pip install pandas
```

3. Ejecuta el preprocesamiento:

```bash
cd preprocessing
python preprocess.py
python generate_insert_sql.py
```

4. En XAMPP/phpMyAdmin importa:

```text
sql/schema.sql
sql/triggers.sql
sql/insert_data.sql
```

5. Copia el proyecto en:

```text
C:/xampp/htdocs/supermarket-sales-db/
```

6. Abre:

```text
http://localhost/supermarket-sales-db/web/
```

## Diagramas

Coloca los diagramas en:

```text
web/img/er_diagram.png
web/img/relational_model.png
```

## Autor

- Paola Rivera

