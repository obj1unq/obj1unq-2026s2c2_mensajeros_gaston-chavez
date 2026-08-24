object paquete {
  var destino = null
  var pago = false

  method pagar() {
    pago = true
  }

  method estaPagado() {
    return pago
  }

  method cambiarDestino(_destino) {
    destino = _destino
  }

  method puedeSerEntregadoEnPor(destino,mensajero) {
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

  method cambiarPeso(_peso){
    peso = _peso
  }

  method pesoNuevoCon(vehiculo) {
     peso + vehiculo.peso()
  }

  method cambiarVehiculo(_vehiculo){
    vehiculo = _vehiculo
  }

  method puedeLlamar() {
    return false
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
      500 + (acoplados * 500)
    }

    method acoplados(cantidad){
        acoplados = acoplados * cantidad
    }

    method cambiarAcoplados(_acoplados){
        acoplados = _acoplados
    }
}