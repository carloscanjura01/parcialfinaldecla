#lang racket

; --- 1. Logica de Clasificacion (Sin cambios, es la parte declarativa)
(define (clasificar-temperatura temp-c)
  (cond
    [(<= temp-c 10) "Temperatura Minima"]
    [(and (> temp-c 10) (<= temp-c 25)) "Temperatura Normal"]
    [(> temp-c 25) "Temperatura Alta"]
    [else "Error: Entrada no valida"]))


; --- 2. Funcion Principal (Manejo de I/O)
(define (iniciar-clasificador)
  (display "Introduce la temperatura en grados Celsius (°C) y presiona Enter: ")
  
  (define entrada (read)) ; Lee el valor como un dato Racket
  
  (if (number? entrada)
      (begin
        (display "Clasificacion: ")
        (displayln (clasificar-temperatura entrada)))
      
      (displayln "ERROR: La entrada debe ser un numero valido.")))


; --- 3. Ejecucion
(iniciar-clasificador)