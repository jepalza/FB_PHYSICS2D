# FB_PHYSICS2D
Freebasic de un sistema de Fisicas 2D sencillo


Es una conversion directa econtrada aqui:  
https://www.blitzbasic.org/forum/topic.php?id=1208  


Es muy simple, pero falla un poco:  
en el ejemplo de cajas y circulos, falla al arrastar un elemento sobre otro, ya que  
se meten uno dentro de otro, y eso no deberia ocurrir.  
Puedes llegar a "encajonar" la esfera 100% dentro de una caja.  
Al final acaban separandose, pero no es lo ideal.  

En el ejemplo 1, tenemos estas instrucciones:  
     *Boton izquierdo, sin soltar, y SIEMPRE a derechas, dibuja una forma  
			Al soltar el boton, la figura cae por su gravedad  
     *Boton derecho permite mover las formas    
     *Boton del medio las borra    

Copiar aqui la dll "b3d.dll" y el fichero "blitz3dsdk.bi" de mi version blitz3d para freebasic -> https://github.com/jepalza/FB_BLITZ3D  

