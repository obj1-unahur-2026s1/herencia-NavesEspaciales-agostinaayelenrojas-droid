
class Nave{
    var velocidad =0
    var direccionRespectoDelsol=0
    var combustible = 0

   method acelerar(cuanto){
    velocidad =( velocidad + cuanto).min(100000)
    
   }

    method desacelerar(cuanto){
        velocidad= (velocidad - cuanto).max(0)
    }
    method irHaciaElSol(){
        direccionRespectoDelsol =  10
    }

    method escaparDelSol(){
        direccionRespectoDelsol = -10
    }

    method ponerseParaleloAlSol(){
        direccionRespectoDelsol = 0
    }
    method acercarseUnPocoAlSol(){
         direccionRespectoDelsol = (direccionRespectoDelsol +1).min(10)
    }

    method alejarseUnPocoDelSol(){
        direccionRespectoDelsol= (direccionRespectoDelsol -1).max(-10)
    }

    method prepararViaje(){
        self.cargarCombustible(30000)
        self.acelerar(5000)
    }

    method cargarCombustible(cant){
        combustible +=cant
    }
    method descargarCombustible(cant){
        combustible -=cant
    }

    method estaTranquila(){
       return combustible >= 4000 and velocidad <= 12000
    }
    method escapar(){}
    method avisar(){}

    method pocaActividad()=true

  method estaDeRelajo() {
    self.estaTranquila() && self.pocaActividad()
  }
  method recibirAmenaza(){
    self.escapar()
    self.avisar()
  }
}

class NaveBaliza inherits Nave{

    var colorBaliza
    var cambiarDeColor = 0

    method colorBaliza()=colorBaliza
    method cambiarColorDeBaliza(colorNuevo){
        colorBaliza=colorNuevo
        cambiarDeColor +=1
    }

    override method prepararViaje(){
        super()
        self.cambiarColorDeBaliza("Verde") 
        self.ponerseParaleloAlSol()
        
    }

    override method estaTranquila() {
         return super().estaTranquila() && colorBaliza != "rojo"
    }
    override method escapar(){
        self.irHaciaElSol()
    }
    override method avisar(){
        self.cambiarColorDeBaliza("rojo")
    }
    override method pocaActividad() {
        return cambiarDeColor == 0
    }
    
}


class NaveDePasajero inherits Nave{
    var cantidadPasajeros =0
    var racionesComida =0
    var racionesBebida=0
    var comidaServida
    var bebidaServida

    method cantidadPasajeros(cant){
        cantidadPasajeros += cant
    }
    method cargarRacionesComida(cantComida){
        racionesComida += cantComida
    }
    method descargarRacionesComida(cantComida){
        racionesComida -=cantComida
    }
    method cargarRacionesBebidas(cantBebida){
        racionesBebida += cantBebida
    }
    method descargarRacionesBebidas(cantBebida){
        racionesBebida -= cantBebida
    }
    override method prepararViaje(){
        self.cargarRacionesComida(cantidadPasajeros * 4)
        self.cargarRacionesBebidas(cantidadPasajeros * 6)
        self.acercarseUnPocoAlSol()
        super()
    }
    override method estaTranquila() {
      return super().estaTranquila()
    }
    override method escapar(){
        self.acelerar(velocidad)
    }
    override method avisar() {
        self.descargarRacionesComida(cantidadPasajeros)
        self.descargarRacionesBebidas(2 * cantidadPasajeros)

        comidaServida += cantidadPasajeros
        bebidaServida += 2 * cantidadPasajeros
    }

    override method pocaActividad() {
        return  comidaServida + bebidaServida < 50
    }
    
}

class NaveDeCombate inherits Nave{
    var visible = true
    var misiles = false
    const mensajes = []

    method ponerseVisible(){
        visible=true
    }
    method ponerseInvisible(){
        visible = false
    }
    method estaInvisible(){
        return !visible
    }


    method desplegarMisiles(){
        misiles=true
    }
    method replegarMisiles() {
      misiles=false
    }
    method misilesDesplegados()= misiles


    method emitirMensaje(mensaje){
        mensajes.add(mensaje)
    }
    method mensajesEmitidos(){
        return mensajes
    }
    method primerMensajeEmitido(){
        return mensajes.first()
    }
    method ultimoMensajeEmitido(){
        return mensajes.last()
    }
    method esEscueta(){
        return mensajes.all({m=> m.length() <=  30})
    }
    method emitioMensaje(mensaje){
        return mensajes.contains(mensaje)
    }
    override method prepararViaje(){
        super()
        self.ponerseVisible()
        self.replegarMisiles()
        self.acelerar(15000)
        self.emitirMensaje("Saliendo en mision")
    }

    
    override method escapar(){
        self.acercarseUnPocoAlSol()
        self.acercarseUnPocoAlSol()
    }
    override method avisar(){
        self.emitirMensaje("Amenaza recibida")
    }
    override method pocaActividad(){
       return  mensajes.size() < 10
    }
    override method estaTranquila(){
        return super().estaTranquila() && !misiles
    }

}

class NaveHospital inherits NaveDePasajero {
    var quirofanosPreparados = false

    method prepararQuirofanos() {
        quirofanosPreparados = true
    }

    method desarmarQuirofanos() {
        quirofanosPreparados = false
    }

    override method estaTranquila() {
        return super().estaTranquila() && !quirofanosPreparados
    }
    override method recibirAmenaza(){
        super()
        self.prepararQuirofanos()
    }

}

class NaveCombateSigilosa inherits NaveDeCombate{

  override method estaTranquila() {
    return super().estaTranquila() && !self.estaInvisible()
  }

  override method escapar() {
    super()
    self.desplegarMisiles()
    self.ponerseInvisible()
  }

}

