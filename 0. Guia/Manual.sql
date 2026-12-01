--Inicializacion de la guia
--1. Como crear una base de datos por medio de los comandos
--1.1 Encuentra la base de datos por defecto llamada Master en la carpeta base de datos del sistema, dale anticlick
--para luego seleccionar nueva consulta, para crear una base de datos copias lo siguiente:-
--CREATE DATABASE (nombre de tu tabla);
--Seleccionas tu codigo y le das a ejecutar (esto haras cada vez que quieras probar el codigo)
--1.2. Como borrar una base de datos por medio de los comandos
--Para borrar una base de datos tienes que colocar el siguiente codigo:-
--DROP DATABASE BDD (Nombre de tu BDD);
--1.3. Como cambiar el nombre de tu base de datos por medio de los comandos
--Para cambiar el nombre solo se necesita esta linea de codigo:
--ALTER DATABASE (Nombre de tu BDD) MODIFY NAME = (Nuevo nombre);
--2. Tipos de datos para la base de datos
--char -> almacena tipo de datos con anchura fijos 
--varchar -> almaecina tipo de datos alfanumericos 
-- text -> almacena tipo de textos
--nchar -> almacena tipo de datos con anchura fijos (borra los espacios)
--nvarchar -> almacena tipo de datos alfanumericos
--bit -> almacena solo datoa de 1 y 0
--int -> almaccena valores numericos
--numeric -> Almacena valores numericos pero restringiendo su anchura
--bigint -> almacena valores numericos mas grandes
--decimal o numeric -> almacena decimales 
--3. Crear tablas para la BDD
-- Para la creacion de una tabla que se va almacenar en la carpeta tablas se emplea lo siguiente
CREATE TABLE Empleados( --CREATE TABLE (Nombre de la tabla)
idempleado int, --clave primaria
nombre varchar(20), 
apellidos varchar(30),
edad numeric(2),
telefono numeric(10),
direccion varchar(100),
fecha_nacimiento date,
salario decimal(18,2), --hasta 18 digitos enteros y 2 decimales
activo char(2), --si,no
); 
--3.1 Como llenar las colunmas de la tabla creada
--Puedes ver mas a detalle los datos de tu tabla con este codigo:
--EXEC sp_help Empleados;
-- Insertamos los datos para nuestra tabla:
insert into Empleados values (
1, 'Juan', 'Ramirez', 32, 1234567890, 'Jr zzz 2023', 
'2007-01-19', 30000.00,'Si'); --Se coloca el tipo de dato seleccionado anteriormente
--Comprobamos que se haya agregado todo en nuestra primera fila:
SELECT * FROM Empleados;
--Si queremos que solo nos de lo que hay en una cierta casilla hacemos lo siguiente:
SELECT nombre from Empleados; --te va a botar solo los nombres registrados
SELECT nombre,apellidos from Empleados; --te va a botar nombres, apellidos registrados
--3.2 Cambiar el nombre de la tabla
--para realizarlo podemos usar esta linea de codigo:
--EXEC sp_rename '(nombre original)','(nuevo nombre)'; 
--al cambiar el nombre las relaciones que tenia la tabla con su nombre original no se podran
--ejecutar de manera correcta, precaucion con eso
--3.3. Eliminar una tabla de tu BDD
--Para esto primero debemos tener una tabla creada de antemano, para luego ejecutar el siguiente comando:
--DROP TABLE (nombre de la tabla);
--3.4. Clausula where
--primero insertamos estos datos a nuestra tabla Empleados creada anteriormente en el punto 3
	 insert into  Empleados values (1, 'Juan', 'Pérez', 25, 1234567890, 'Calle 123', '1978-06-15', 2500.00, 'SI');
	  insert into Empleados values (2, 'María', 'López', 30, 9876543210, 'Avenida 456', '1980-03-20', 3000.00, 'SI');
	  insert into Empleados values (3, 'Carlos', 'González', 28, 5555555555, 'Calle 789', '1979-11-10', 2800.00, 'SI');
	  insert into Empleados values (4, 'Ana', 'Martínez', 35, 9998887770, 'Avenida 012', '1977-09-05', 3500.00, 'SI');
	  insert into Empleados values (5, 'Pedro', 'Sánchez', 22, 1112223334, 'Calle 567', '1980-01-25', 2000.00, 'SI');
	  insert into Empleados values (6, 'Laura', 'Ramírez', 31, 4444444444, 'Avenida 890', '1978-07-12', 3200.00, 'SI');
	  insert into Empleados values (7, 'Luis', 'Torres', 29, 7777777777, 'Calle 345', '1979-04-18', 2700.00, 'SI');
	  insert into Empleados values (8, 'Carmen', 'Hernández', 27, 6666666666, 'Avenida 678', '1980-02-03', 2600.00, 'SI');
	  insert into Empleados values (9, 'Jorge', 'García', 33, 2223334445, 'Calle 901', '1977-12-27', 3400.00, 'SI');
	  insert into Empleados values (10, 'Silvia', 'Lara', 24, 8889990000, 'Avenida 234', '1980-05-09', 2200.00, 'SI');
	  insert into Empleados values (11, 'Roberto', 'Rojas', 26, 3334445556, 'Calle 567', '1979-02-14', 2400.00, 'SI');
	  insert into Empleados values (12, 'Patricia', 'Cruz', 32, 2223334444, 'Avenida 890', '1978-08-21', 3100.00, 'SI');
	  insert into Empleados values (13, 'Daniel', 'Gómez', 29, 5556667778, 'Calle 123', '1979-06-06', 2800.00, 'SI');
	  insert into Empleados values (14, 'Sara', 'Vargas', 34, 6667778889, 'Avenida 456', '1977-04-01', 3300.00, 'SI');
	  insert into Empleados values (15, 'Hugo', 'Orozco', 23, 9998887776, 'Calle 789', '1980-03-16', 2100.00, 'SI');
--Comprobamos que los datos hayan sido ingresados de forma correcta con el select * from Empleados; 
--El where nos ayuda a filtrar filas por datos especificos, por ejemplo si yo busco al empleado Juan debo colocar lo siguiente:
select * from Empleados where nombre='Juan';
--Este comando ayuda a filtrar toda la fil, ya no solo el dato
--3.5. 