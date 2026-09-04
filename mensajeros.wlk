object paquete {
  var destino = puentebrooklyn
  var pago = false

  method pagar() {
    pago = true
  }

  method estaPagado() {
    return pago
  }

  method destino(_destino) {
    destino = _destino
  }

  method puedeSerEntregadoPorEn(mensajero) {
    return self.estaPagado() && destino.puedeDejarPasar(mensajero)
  }

  method destino() {
    return destino
  }
}

object puentebrooklyn{
    method precio(){
        return 150
    }

    method puedeDejarPasar(mensajero) {
      return mensajero.peso() < 1000
    }
}

object lamatrix{
    method precio() {
      return 500
    }

    method puedeDejarPasar(mensajero) {
      return mensajero.puedeLlamar()
    }
}

object jeangray {
  method peso() {
    return 65
  }

  method puedeLlamar() {
    return true 
  }
}

object neo {
    var credito = false
    
    method peso() {
      return 0
    }

    method recargarCredito() {
      credito = true
    }

    method puedeLlamar() {
      return credito
    }
}

object saraconnor {
  var peso = 0
	var vehiculo = camion

	method peso() {
		return peso + vehiculo.peso()
	}

	method vehiculo(_vehiculo) {
		vehiculo = _vehiculo
	}

	method puedeLlamar() {
		return false
	}
	
	method peso(_peso){ // peso es configurable
		peso = _peso
	}
}

object moto {
    method peso(){
        return 100
    }
}

object camion{
    var acoplados = 0

    method peso() {
      return 500 + (acoplados * 500)
    }

    method acoplados(_acoplados){
        acoplados = _acoplados
    }
}