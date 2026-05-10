import magos.*
object academia {
    const equipo = []
    const candidatos = []
    method asignarAAcademia(mago) {
      if (self.cumpleCondicion(mago)){
        candidatos.remove(mago)
        equipo.add(mago)
      }
      else
        self.agregarSiNoExiste(mago)
    }

    method agregarSiNoExiste(unMago){
        if(candidatos.contains(unMago))
        candidatos.add(unMago)
    }

    method volverAEvaluar(){
        candidatos.forEach({c => equipo.add(c) candidatos.remove(c)})
    }

    method cumpleCondicion(unMago) = unMago.energia()>40 && unMago.poder()>=30
    method entrenarEquipo() {
        equipo.forEach({m => m.entrenar()})
    }
    method entrenarCandidato(unMago) {
      if(candidatos.contains(unMago))
        unMago.entrenar()
    }
    method entrenarCandidatosConEnergiaAlta(){
        self.cantidatosConEnergiaAlta().forEach({m => m.entrenar()})
    }
    method cantidatosConEnergiaAlta(){
        return candidatos.filter({m => m.energia()>50})
    }

}