CREATE DATABASE gestorhorariocesde

USE gestorhorariocesde

CREATE TABLE tipoPersona(
id_rol	INT PRIMARY KEY IDENTITY(1,1), 
rol_persona	VARCHAR(40),
);
CREATE TABLE persona(
identificacionPersona VARCHAR(15) PRIMARY KEY, 
nombrePersona VARCHAR(40),
correoPersona VARCHAR(40),
contrasenaPersona VARCHAR(20),
id_rol INT FOREIGN KEY REFERENCES tipoPersona(id_rol),
);
CREATE TABLE materia(
id_Materia INT PRIMARY KEY IDENTITY(1,1),
nombreMateria VARCHAR(20)
);
CREATE TABLE sede(
id_sede INT PRIMARY KEY IDENTITY(1,1),
nombreSede VARCHAR(20)
);
CREATE TABLE aula(
id_aula INT PRIMARY KEY IDENTITY(1,1),
numeroAula VARCHAR(20),
capacidadAula VARCHAR (20)
);
CREATE TABLE horarioAdmin(
id_Horario INT PRIMARY KEY IDENTITY(1,1),
fechaInicio DATE,
horaInicio TIME,
horaFin TIME,
inicioPeriodo DATE,
finPeriodo DATE,
recurrenciaDiaAdmin VARCHAR(15),
id_Materia INT FOREIGN KEY REFERENCES materia (id_Materia),
id_sede INT FOREIGN KEY REFERENCES sede (id_sede),
id_aula INT FOREIGN KEY REFERENCES aula (id_aula),
identificacionPersona VARCHAR(15) FOREIGN KEY REFERENCES persona (identificacionPersona)
);	
CREATE TABLE horarioProfesor(
id_HorarioProfesor INT PRIMARY KEY IDENTITY(1,1),
materiaProfesor VARCHAR(15),
fechaInicioProfesor DATE,
horaInicioProfesor TIME,
horaFinProfesor TIME,
instituto VARCHAR(15),
recurrenciaDiaProfesor VARCHAR(15),
fechaFinalizacionProfesor DATE,
identificacionPersona VARCHAR(15) FOREIGN KEY REFERENCES persona (identificacionPersona)
);