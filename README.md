# 💉 Control de Aplicación de Vacunas

> **Proyecto Final** — Fundamentos de la Programación · FI UNMdP

Sistema de control y procesamiento de datos de vacunación desarrollado en **Free Pascal**. El programa gestiona información de centros de vacunación, tipos de vacunas y dosis aplicadas, generando reportes detallados por centro y fecha, junto con un ranking general de vacunas según cantidad total de dosis.

---

## 📋 Descripción

El sistema procesa archivos binarios (`.dat`) que contienen registros de vacunas disponibles y aplicaciones realizadas en distintos centros de vacunación del país. A partir de estos datos, genera un listado con corte de control por **centro de vacunación** y **fecha**, mostrando:

- Cantidad de dosis aplicadas por vacuna.
- Cantidad de últimas dosis aplicadas (esquema completo).
- Vacuna con mayor cantidad de dosis aplicadas por fecha y centro.
- Ranking general de vacunas ordenado por total de dosis aplicadas.

La salida se muestra por pantalla y se vuelca simultáneamente a un archivo de texto (`pantalla.txt`).

---

## 🏗️ Estructura del Proyecto

```
fundamentos/
├── ProyFinal.pas            # Programa principal — procesamiento y reportes
├── cargador/
│   ├── ProyFinal_Cargador.pas   # Utilidad de carga de datos (texto → binario)
│   ├── VacTEXT.txt              # Datos fuente: catálogo de vacunas
│   ├── VacAplicTEXT.txt         # Datos fuente: aplicaciones de vacunas
│   └── Vacunas.Dat              # Archivo binario generado (vacunas)
└── README.md
```

---

## 📦 Archivos de Datos

### Catálogo de Vacunas (`VacTEXT.txt`)

Contiene el listado de vacunas disponibles con su código, cantidad de dosis del esquema y nombre:

| Código | Dosis | Nombre        |
|--------|-------|---------------|
| Anti   | 2     | Antigripal    |
| HepA   | 3     | Hepatitis A   |
| Poli   | 3     | Poliomelitis  |
| Meni   | 4     | Meningitis    |
| HepB   | 2     | Hepatitis B   |
| Rota   | 1     | Rotavirus     |
| Tube   | 3     | Tuberculosis  |

### Aplicaciones (`VacAplicTEXT.txt`)

Registros de dosis aplicadas con la estructura:

```
CentroVac  Fecha      CodVac  IdPaciente  NroDosis
AAA1       20010101   Anti    1111        1
```

Los datos están ordenados por **centro de vacunación**, luego por **fecha** y luego por **código de vacuna**.

---

## ⚙️ Compilación y Ejecución

### Requisitos

- [Free Pascal Compiler (FPC)](https://www.freepascal.org/) ≥ 3.0

### Paso 1 — Generar archivos binarios

Primero se deben generar los archivos `.dat` a partir de los datos de texto:

```bash
cd cargador/
fpc ProyFinal_Cargador.pas
./proyfinal_cargador
```

Esto genera:
- `Vacunas.Dat` — archivo binario con el catálogo de vacunas.
- `VacAplicadas.Dat` — archivo binario con las aplicaciones registradas.

### Paso 2 — Copiar archivos binarios al directorio raíz

```bash
cp Vacunas.Dat ../
cp VacAplicadas.Dat ../
```

### Paso 3 — Compilar y ejecutar el programa principal

```bash
cd ..
fpc ProyFinal.pas
./proyfinal
```

---

## 🧩 Arquitectura del Código

### Programa Principal (`ProyFinal.pas`)

| Componente | Descripción |
|---|---|
| `RegistroVac` | Carga el catálogo de vacunas desde el archivo binario a un arreglo en memoria |
| `BusquedaVac` | Búsqueda lineal inversa de una vacuna por código en el arreglo |
| `SortVac` | Ordenamiento por selección (Bubble Sort) del ranking de vacunas por total de dosis |
| `Listado` | Procedimiento principal con **corte de control** anidado por centro → fecha → vacuna |

### Cargador (`ProyFinal_Cargador.pas`)

| Componente | Descripción |
|---|---|
| `existe` | Verifica la existencia de un archivo de texto usando `{$I-}` / `{$I+}` |
| `RegistroVac` | Convierte `VacTEXT.txt` → `Vacunas.Dat` |
| `RegistroVacAplic` | Convierte `VacAplicTEXT.txt` → `VacAplicadas.Dat` (agrega centinela `ZZZZ`) |

### Tipos de Datos

```pascal
TRVac = record          // Registro de vacuna
  CodVac:  String[4];
  Nombre:  String[15];
  Dosis:   Byte;
end;

TRAplic = record        // Registro de aplicación
  CentroVac, CodVac, Id: String[4];
  Fecha:       String[8];
  DosisAplic:  Byte;
end;
```

---

## 📊 Ejemplo de Salida

```
Secretaria de Salud Argentina: Control de Vacunas
-------------------------------------
Centro: AAA1
Fecha: 20010101
Vacuna         Cant. Dosis aplicadas     Cant. Ultima dosis
Antigripal          1                       0
Hepatitis A         3                       2
Hepatitis B         1                       0
Poliomelitis        1                       0
Meningitis          4                       1
Rotavirus           1                       0
Tuberculosis        1                       0
Vacuna con mayor cantidad de dosis aplicadas: Meningitis

...

Vacuna         Cant. Total Dosis
Tuberculosis       7
Antigripal        10
...
```

---

## 📚 Conceptos Aplicados

- **Archivos con tipo** (archivos binarios de registros en Pascal)
- **Corte de control** anidado (centro → fecha → vacuna)
- **Búsqueda lineal** en arreglos
- **Ordenamiento por selección** (Selection Sort)
- **Registros** (`record`) y tipos definidos por el usuario
- **Volcado dual** de salida (pantalla + archivo de texto)
- **Centinela** (`ZZZZ`) para control de fin de archivo

---

## 🎓 Información Académica

| | |
|---|---|
| **Materia** | Fundamentos de la Programación |
| **Facultad** | Facultad de Ingeniería — UNMdP |
| **Lenguaje** | Free Pascal |
| **Compilador** | Free Pascal Compiler (FPC) |

---

## 📄 Licencia

Proyecto académico con fines educativos. Universidad Nacional de Mar del Plata.
