create database GestionCocheras
use GestionCocheras

create table Auto
(
	patente varchar(10),
	fechaCompra date,
	descripcion varchar(50),
	KM int,
	fecha_eliminacion date,
	primary key (patente)
)

create table Garage
(
	codigo int,
	localidad varchar(50),
	superficie decimal(12,2),
	calle varchar(50),
	altura int,
	codigo_postal varchar(15),
	capacidad_max int,
	primary key (codigo)
)

create table Estacionado
(
	patente varchar(10),
	codigo int,
	fechaDesde date,
	fechaHasta date,
	constraint PK_Estacionado primary key (patente, codigo, fechaDesde),
	foreign key (patente) references Auto (patente),
	foreign key (codigo) references Garage (codigo)
)

-- insertando 30 autos
insert into Auto (patente, fechaCompra, descripcion, KM, fecha_eliminacion) values
('AA123BB', '2021-03-15', 'Toyota Corolla', 45000, null),
('AD456CC', '2023-01-10', 'Ford Ranger', 15000, null),
('AF789DD', '2024-02-20', 'Fiat Cronos', 5000, null),
('AE111FF', '2022-06-05', 'Peugeot 208', 32000, null),
('AB222GG', '2019-11-30', 'Volkswagen Gol', 85000, null),
('AC333HH', '2020-08-12', 'Chevrolet Cruze', 55000, null),
('AG444JJ', '2025-01-15', 'Toyota Hilux', 1000, null),
('AA555KK', '2018-05-22', 'Renault Sandero', 92000, null),
('AD666LL', '2023-09-01', 'Ford Focus', 22000, null),
('AF777MM', '2024-05-10', 'Nissan Versa', 8000, null),
('AE888NN', '2022-12-01', 'Jeep Renegade', 28000, null),
('AB999OO', '2019-04-18', 'Volkswagen Amarok', 75000, null),
('AC000PP', '2020-10-30', 'Fiat Toro', 48000, null),
('AG121QQ', '2024-11-05', 'Peugeot 3008', 3500, null),
('AA232RR', '2017-02-14', 'Chevrolet Onix', 110000, '2024-01-01'), 
('AD343SS', '2023-07-20', 'Toyota Yaris', 18000, null),
('AF454TT', '2024-03-12', 'Citroen C4', 6000, null),
('AE565UU', '2022-09-09', 'Ford Territory', 35000, null),
('AB676VV', '2019-01-25', 'Honda HR-V', 88000, null),
('AC787WW', '2021-06-15', 'Volkswagen Polo', 42000, null),
('AG898XX', '2025-02-01', 'Fiat Pulse', 500, null),
('AA909YY', '2018-11-11', 'Renault Logan', 95000, null),
('AD010ZZ', '2023-04-05', 'Nissan Kicks', 25000, null),
('AF121AB', '2024-08-20', 'Toyota SW4', 4000, null),
('AE232CD', '2022-02-28', 'Chevrolet Tracker', 38000, null),
('AB343EF', '2019-07-07', 'Ford Ecosport', 80000, null),
('AC454GH', '2020-12-12', 'Peugeot Partner', 60000, null),
('AG565IJ', '2025-03-01', 'Renault Kangoo', 100, null),
('AA676KL', '2016-06-30', 'Volkswagen Vento', 120000, '2023-12-31'), 
('AD787MN', '2023-10-15', 'Mercedes Benz Sprinter', 12000, null);

-- insertando 10 
insert into Garage (codigo, localidad, superficie, calle, altura, codigo_postal, capacidad_max) values
(1, 'Palermo', 2500.50, 'Av. Santa Fe', 3240, 'C1425', 450), 
(2, 'Belgrano', 300.00, 'Av. Cabildo', 1500, 'C1426', 50), 
(3, 'Centro', 5000.00, 'Corrientes', 900, 'C1043', 800),   
(4, 'Caballito', 150.00, 'Av. Rivadavia', 5400, 'C1424', 25),
(5, 'Recoleta', 400.00, 'Callao', 1200, 'C1023', 80),  
(6, 'Merlo', 80.00, 'Av. Del Libertador', 450, 'B1722', 12), 
(7, 'Morón', 350.25, '9 de Julio', 230, 'B1708', 65),
(8, 'San Telmo', 50.00, 'Defensa', 800, 'C1143', 8),   
(9, 'Villa Urquiza', 1200.00, 'Triunvirato', 4100, 'C1431', 220), 
(10, 'San Isidro', 3500.00, 'Centenario', 500, 'B1642', 600);    

insert into Estacionado (patente, codigo, fechaDesde, fechaHasta) values
-- Autos viejos con historial antiguo (hace mas de 5-10 años) y repetidos
('AA676KL', 1, '2016-07-10', '2016-07-15'),
('AA676KL', 1, '2017-02-20', '2017-02-21'),
('AA676KL', 3, '2018-01-05', '2018-01-20'),
('AA676KL', 5, '2019-11-11', '2019-11-12'),
('AA232RR', 2, '2017-03-15', '2017-03-16'),
('AA232RR', 2, '2017-04-01', '2017-04-05'),
('AA232RR', 4, '2018-08-08', '2018-08-10'),
('AA555KK', 6, '2018-06-01', '2018-06-30'),
('AA555KK', 7, '2019-05-05', '2019-05-06'),
('AA555KK', 6, '2020-01-10', '2020-01-15'),
-- Autos de antiguedad media (2019-2021) rotando por varios garages
('AB222GG', 10, '2019-12-01', '2019-12-05'),
('AB222GG', 9, '2020-03-15', '2020-04-15'), -- Estancia larga
('AB222GG', 10, '2021-01-01', '2021-01-02'),
('AB999OO', 8, '2019-05-20', '2019-05-22'),
('AB676VV', 3, '2019-02-14', '2019-02-14'),
('AB343EF', 5, '2020-09-09', '2020-09-10'),
('AC333HH', 1, '2020-08-20', '2020-08-25'),
('AC333HH', 2, '2021-02-01', '2021-02-28'),
('AC000PP', 4, '2020-11-05', '2020-11-07'),
('AC787WW', 6, '2021-07-20', '2021-07-22'),
('AC454GH', 7, '2021-01-10', '2021-01-11'),
('AA123BB', 3, '2021-04-01', '2021-04-05'),
('AA123BB', 3, '2022-05-05', '2022-05-06'),
-- Autos mas recientes (2022-2023)
('AE111FF', 8, '2022-06-10', '2022-06-12'),
('AE111FF', 8, '2022-07-01', '2022-07-05'), -- Mismo auto, mismo garage, otra fecha
('AE888NN', 9, '2023-01-15', '2023-01-20'),
('AE565UU', 1, '2022-10-10', '2022-10-15'),
('AE232CD', 2, '2022-03-05', '2022-03-06'),
('AD456CC', 5, '2023-02-14', '2023-02-15'),
('AD666LL', 4, '2023-09-05', '2023-09-10'),
('AD343SS', 10, '2023-08-01', '2023-08-30'),
('AD010ZZ', 6, '2023-05-05', '2023-05-06'),
('AD787MN', 3, '2023-11-11', '2023-11-13'),
-- Autos muy nuevos (2024-2025)
('AF789DD', 1, '2024-03-01', '2024-03-02'),
('AF777MM', 2, '2024-06-15', '2024-06-16'),
('AF454TT', 7, '2024-04-01', '2024-04-02'),
('AF121AB', 9, '2024-09-20', '2024-09-25'),
('AG444JJ', 5, '2025-01-20', '2025-01-21'),
('AG121QQ', 8, '2025-02-10', '2025-02-12'),
('AG898XX', 10, '2025-03-05', '2025-03-06'),
-- Rellenando con mas historial disperso para cumplir los 50
('AA676KL', 2, '2022-01-01', '2022-01-02'), -- El auto viejo vuelve a aparecer años despues
('AB222GG', 1, '2023-05-05', '2023-05-05'),
('AA555KK', 5, '2021-08-08', '2021-08-09'),
('AC333HH', 4, '2022-12-24', '2022-12-25'),
('AD456CC', 1, '2024-01-01', '2024-01-10'),
('AA909YY', 3, '2019-09-09', '2019-09-15'), -- Auto que casi no se usaba
('AA909YY', 3, '2023-09-09', '2023-09-10'), -- Vuelve al mismo garage 4 años despues
('AE232CD', 6, '2024-02-20', '2024-02-21'),
('AF789DD', 5, '2025-01-05', '2025-01-10'),
('AG565IJ', 1, '2025-03-10', '2025-03-11');
