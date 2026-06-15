Algoritmo PeleaRobots
		Definir fuerza1, agilidad1, curacion1, nivel1, ataque1 Como Entero
		Definir fuerza2, agilidad2, curacion2, nivel2, ataque2 Como Entero
		Definir vida1, vida2 Como Entero
		Definir turno Como Entero
		
		// Inicialización de los atributos del Robot 1
		fuerza1 = 10
		agilidad1 = 8
		curacion1 = 5
		nivel1 = 1
		ataque1 = 3
		vida1 = 100
		
		// Inicialización de los atributos del Robot 2
		fuerza2 = 9
		agilidad2 = 7
		curacion2 = 6
		nivel2 = 1
		ataque2 = 4
		vida2 = 100
		
		// Situación 1: El Robot 1 ataca primero
		Escribir "Situación 1: Robot 1 ataca primero"
		Mientras vida1 > 0 Y vida2 > 0 Hacer
			// Robot 1 ataca
			vida2 = vida2 - (ataque1 + fuerza1)
			Escribir "Robot 1 ataca a Robot 2. Vida de Robot 2: ", vida2
			
			Si vida2 <= 0 Entonces
				Escribir "Robot 2 ha sido destruido. Robot 1 gana!"
			FinSi
			
			// Robot 2 ataca
			vida1 = vida1 - (ataque2 + fuerza2)
			Escribir "Robot 2 ataca a Robot 1. Vida de Robot 1: ", vida1
			
			Si vida1 <= 0 Entonces
				Escribir "Robot 1 ha sido destruido. Robot 2 gana!"
			FinSi
		FinMientras
		
		// Reiniciar vidas para la segunda situación
		vida1 = 100
		vida2 = 100
		
		// Situación 2: El Robot 2 ataca primero
		Escribir "Situación 2: Robot 2 ataca primero"
		Mientras vida1 > 0 Y vida2 > 0 Hacer
			// Robot 2 ataca
			vida1 = vida1 - (ataque2 + fuerza2)
			Escribir "Robot 2 ataca a Robot 1. Vida de Robot 1: ", vida1
			
			Si vida1 <= 0 Entonces
				Escribir "Robot 1 ha sido destruido. Robot 2 gana!"
			FinSi
			
			// Robot 1 ataca
			vida2 = vida2 - (ataque1 + fuerza1)
			Escribir "Robot 1 ataca a Robot 2. Vida de Robot 2: ", vida2
			
			Si vida2 <= 0 Entonces
				Escribir "Robot 2 ha sido destruido. Robot 1 gana!"
			FinSi
		FinMientras
FinAlgoritmo
