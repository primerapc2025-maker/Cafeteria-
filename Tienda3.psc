Algoritmo InicioSesion
    Definir usuarioCorrecto, usuarioIngresado Como Cadena
    Definir ClaveCorrecto, ClaveIngresado Como Cadena
    Definir ingreso Como Logico
    Definir intentos Como Entero
	Definir opc Como Entero
	Definir totalProductos Como Entero
	Definir nombres Como Caracter
	Definir precios Como Real
	Definir unidades Como Entero
	definir nombresClientes Como Caracter
	Definir telefonos Como Caracter
	Definir totalClientes Como Entero
	
	Definir nombreVenta Como Caracter
	Definir cantidadVenta Como Entero
	Definir precioVenta Como Real
	Definir totalVenta Como Real
	Definir totalVentas Como Real
	Definir totalRegistrosVentas Como Entero
	Definir clienteVenta Como Caracter
	
	Dimension nombres[11]
	Dimension precios[11]
	Dimension unidades[11]
	Dimension nombresClientes[11]
	Dimension telefonos[11]
	
	Dimension clienteVenta[21]
	Dimension nombreVenta[21]
	Dimension cantidadVenta[21]
	Dimension precioVenta[21]
	Dimension totalVenta[21]
	
	totalProductos <- 0
	totalClientes <- 0
	totalVentas <- 0
	totalRegistrosVentas <- 0
	
    
    usuarioCorrecto <- "carlos"
    ClaveCorrecto <- "hola"
    ingreso <- Falso
    intentos <- 0
    
    Mientras ingreso = Falso Y intentos < 3 Hacer
        Escribir "--- INICIO DE SESIÓN ---"
        Escribir "Ingrese su usuario:"
        Leer usuarioIngresado
        
        Escribir "Ingrese su contraseña (se ocultará al presionar Enter):"
        Leer ClaveIngresado
        
        Si usuarioIngresado <> usuarioCorrecto O ClaveIngresado <> ClaveCorrecto Entonces
            intentos <- intentos + 1
            Escribir "Usuario o contraseña incorrectos. Intente de nuevo."
            Escribir "Número de intentos fallidos: ", intentos
            Escribir "" 
        Sino
            Escribir "¡Acceso concedido! Bienvenido al sistema."
            ingreso <- Verdadero
        FinSi
    FinMientras
    
    Si intentos = 3 Y ingreso = Falso Entonces
        Escribir "Máximo de intentos permitido. Cuenta bloqueada."
    FinSi
    
//=================================================
	
	si intentos < 3 Y ingreso = Verdadero Entonces
		
		opc <- 0
		Mientras opc <> 5
			Escribir "=================="
			Escribir "     TIENDA"
			Escribir "=================="
			Escribir "1:Cliente"
			Escribir "2:Productos"
			Escribir "3:inventario"
			Escribir "4:Ventas"
			Escribir "5:Salir"
			Escribir "=================="
			Leer opc
			
			si opc = 1
				cliente(nombresClientes, telefonos, totalClientes)
			SiNo
				si opc = 2
					productos(nombres, precios, unidades, totalProductos)
				FinSi
				si opc = 3
					inventario(nombres, precios, unidades, totalProductos)
				FinSi
				si opc = 4
					ventas(nombresClientes, totalClientes, nombres, precios, unidades, totalProductos, clienteVenta, nombreVenta, cantidadVenta, precioVenta, totalVenta, totalVentas, totalRegistrosVentas)
				FinSi
			FinSi
		FinMientras
		Escribir "saliendo..."
		
	FinSi
	

	
FinAlgoritmo

//=================================================
Funcion cliente(nombresClientes Por Referencia, telefonos Por Referencia, totalClientes Por Referencia)
	
	Escribir "=================="
	Escribir "     CLIENTE"
	Escribir "=================="
	Escribir "1:Registrar"
	Escribir "2:Lista"
	Escribir "3:Regresar"
	Escribir "=================="
	Leer opc
	
	Mientras opc <> 3
		Si opc = 1 Entonces
			
			Limpiar Pantalla
			totalClientes <- totalClientes + 1
			
			Escribir "Nombre del cliente:"
			Leer nombresClientes[totalClientes]
			
			Escribir "Telefono:"
			Leer telefonos[totalClientes]
			
			Escribir "Cliente registrado correctamente."
			Escribir "Pulsa cualquier letra para regresar "
			Esperar Tecla
			
		SiNo
			
			Si opc = 2 Entonces
				
				Si totalClientes = 0 Entonces
					Escribir "No hay clientes registrados."
				SiNo
					Para i <- 1 Hasta totalClientes Hacer
						Escribir "Cliente ",i
						Escribir "Nombre: ",nombresClientes[i]
						Escribir "Telefono: ",telefonos[i]
						Escribir "--------------------------"
					FinPara
				FinSi
				
				Esperar Tecla
				
			FinSi
			
		FinSi
		
		Escribir "=================="
		Escribir "1:Registrar"
		Escribir "2:Lista"
		Escribir "3:Regresar"
		Leer opc
		
	FinMientras
	
	Escribir "Saliendo....."
	
FinFuncion
//=================================================
Funcion productos(nombres Por Referencia, precios Por Referencia, unidades Por Referencia, totalProductos Por Referencia)
	
	Escribir "===================="
	Escribir "     PRODUCTOS"
	Escribir "===================="
	Escribir "1. Registrar producto"
	Escribir "2. Regresar"
	Escribir "===================="
	Leer opc
	
	Segun opc Hacer
		
		1:
			Limpiar Pantalla
			
			totalProductos <- totalProductos + 1
			
			Escribir "Nombre del producto:"
			Leer nombres[totalProductos]
			
			Escribir "Precio del producto:"
			Leer precios[totalProductos]
			
			Escribir "Cantidad de unidades:"
			Leer unidades[totalProductos]
			
			Escribir "Producto registrado correctamente."
			Escribir "Pulsa cualquier letra para regresar "
			Esperar Tecla
			
		2:
			Escribir "Regresando..."
			
		De Otro Modo:
			Escribir "Opcion invalida."
			Esperar Tecla
			
	FinSegun
FinFuncion
//=================================================
Funcion inventario(nombres Por Referencia, precios Por Referencia, unidades Por Referencia, totalProductos Por Referencia)
	Escribir "=================="
	Escribir "     INVENTARIO"
	Escribir "=================="
	Escribir "1:Lista de inventario"
	Escribir "2:Alertas"
	Escribir "3:regresar"
	Escribir "=================="
	leer opc 
	
	Mientras opc <> 3
		si opc = 1
			Escribir "========================="
			Escribir "   LISTA DE INVENTARIO "
			Escribir "========================="
			Limpiar Pantalla
			Escribir "=========== LISTA DE PRODUCTOS ==========="
			
			Si totalProductos = 0 Entonces
				Escribir "No hay productos registrados."
				Escribir "Pulsa cualquier letra para regresar "
			SiNo
				Para i <- 1 Hasta totalProductos Hacer
					Escribir "Producto ",i
					Escribir "Nombre: ",nombres[i]
					Escribir "Precio: $",precios[i]
					Escribir "Unidades: ",unidades[i]
					Escribir "-----------------------------------"
					Escribir "Pulsa cualquier letra para regresar "
				FinPara
			FinSi
			
			Esperar Tecla
			
			Escribir ""
			Escribir "Ingrese una opcion (1 inventario),(2 Alertas),(3 regresar)"
			leer opc
		SINO 
			si opc = 2
				Escribir "========================="
				Escribir "         !ALERTAS¡  "
				Escribir "========================="
			FinSi
			
			Para i <- 1 Hasta totalProductos Hacer
				Si unidades[i] < 10 Entonces  
					Escribir "Producto ", i
					Escribir "Nombre: ", nombres[i]
					Escribir "Unidades: ", unidades[i], " ¡POCAS UNIDADES!"
					Escribir "------------------------------------"
				FinSi
				Escribir "Pulsa cualquier letra para regresar"
			FinPara
			Esperar Tecla
			Escribir ""
			Escribir "Ingrese una opcion (1 inventario),(2 Alertas),(3 regresar)"
			leer opc
		FinSi
	FinMientras
	
	Escribir "Saliendo....."
	
FinFuncion
//=================================================
Funcion ventas(nombresClientes Por Referencia, totalClientes Por Referencia, nombres Por Referencia, precios Por Referencia, unidades Por Referencia, totalProductos Por Referencia, clienteVenta Por Referencia, nombreVenta Por Referencia, cantidadVenta Por Referencia, precioVenta Por Referencia, totalVenta Por Referencia, totalVentas Por Referencia, totalRegistrosVentas Por Referencia)
	
	Definir opc, i, clienteSeleccionado, producto Como Entero
	
	Escribir "=================="
	Escribir "     VENTAS"
	Escribir "=================="
	Escribir "1:Registrar ventas"
	Escribir "2:Ventas realizadas"
	Escribir "3:Total de ventas"
	Escribir "4:Regresar"
	Escribir "=================="
	Leer opc
	
	Mientras opc <> 4 Hacer
		
		Si opc = 1 Entonces
			
			Limpiar Pantalla
			
			Si totalClientes = 0 Entonces
				Escribir "No hay clientes registrados."
			Sino
				
				Si totalProductos = 0 Entonces
					Escribir "No hay productos registrados."
				Sino
					
					totalRegistrosVentas <- totalRegistrosVentas + 1
					
					Escribir "======= CLIENTES ======="
					Para i <- 1 Hasta totalClientes
						Escribir i,". ",nombresClientes[i]
					FinPara
					
					Escribir "Seleccione el cliente:"
					Leer clienteSeleccionado
					
					Si clienteSeleccionado >= 1 Y clienteSeleccionado <= totalClientes Entonces
						
						clienteVenta[totalRegistrosVentas] <- nombresClientes[clienteSeleccionado]
						
						Escribir "======= PRODUCTOS ======="
						
						Para i <- 1 Hasta totalProductos
							Escribir i,". ",nombres[i]," Stock:",unidades[i]," Precio:$",precios[i]
						FinPara
						
						Escribir "Seleccione el producto:"
						Leer producto
						
						Si producto >= 1 Y producto <= totalProductos Entonces
							
							Escribir "Cantidad:"
							Leer cantidadVenta[totalRegistrosVentas]
							
							Si cantidadVenta[totalRegistrosVentas] <= unidades[producto] Entonces
								
								nombreVenta[totalRegistrosVentas] <- nombres[producto]
								precioVenta[totalRegistrosVentas] <- precios[producto]
								
								totalVenta[totalRegistrosVentas] <- cantidadVenta[totalRegistrosVentas] * precioVenta[totalRegistrosVentas]
								
								totalVentas <- totalVentas + totalVenta[totalRegistrosVentas]
								
								unidades[producto] <- unidades[producto] - cantidadVenta[totalRegistrosVentas]
								
								Escribir "Venta registrada correctamente."
								
							Sino
								Escribir "No hay suficiente inventario."
								totalRegistrosVentas <- totalRegistrosVentas - 1
							FinSi
							
						Sino
							Escribir "Producto no válido."
							totalRegistrosVentas <- totalRegistrosVentas - 1
						FinSi
						
					Sino
						Escribir "Cliente no válido."
						totalRegistrosVentas <- totalRegistrosVentas - 1
					FinSi
					
				FinSi
				
			FinSi
			
			Esperar Tecla
			
		FinSi
		
		Si opc = 2 Entonces
			
			Limpiar Pantalla
			
			Si totalRegistrosVentas = 0 Entonces
				Escribir "No hay ventas registradas."
			Sino
				
				Para i <- 1 Hasta totalRegistrosVentas
					
					Escribir "Venta ",i
					Escribir "Cliente: ",clienteVenta[i]
					Escribir "Producto: ",nombreVenta[i]
					Escribir "Cantidad: ",cantidadVenta[i]
					Escribir "Precio: $",precioVenta[i]
					Escribir "Total: $",totalVenta[i]
					Escribir "-----------------------------"
					
				FinPara
				
			FinSi
			
			Esperar Tecla
			
		FinSi
		
		Si opc = 3 Entonces
			
			Limpiar Pantalla
			Escribir "===================="
			Escribir "TOTAL DE VENTAS"
			Escribir "===================="
			Escribir "Total vendido: $",totalVentas
			Esperar Tecla
			
		FinSi
		
		Limpiar Pantalla
		Escribir "=================="
		Escribir "     VENTAS"
		Escribir "=================="
		Escribir "1:Registrar ventas"
		Escribir "2:Ventas realizadas"
		Escribir "3:Total de ventas"
		Escribir "4:Regresar"
		Escribir "=================="
		Leer opc
		
	FinMientras
	
FinFuncion