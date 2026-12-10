# FB_PHYSICS2D
Freebasic de un sistema de Físicas 2D sencillo


Es una conversión directa encontrada aquí:  
https://www.blitzbasic.org/forum/topic.php?id=1208  


Es muy simple, pero falla un poco:  
    en el ejemplo de cajas y circulos, falla al arrastar un elemento sobre otro, ya que  
    se meten uno dentro de otro, y eso no debería ocurrir.  
    Puedes llegar a "encajonar" la esfera 100% dentro de una caja.  
    Al final acaban separándose, pero no es lo ideal.  

En el ejemplo 1, tenemos estas instrucciones:  
     *Botón izquierdo, sin soltar, y SIEMPRE a derechas, dibuja una forma  
			Al soltar el botón, la figura cae por su gravedad  
     *Botón derecho permite mover las formas    
     *Botón del medio las borra    

Copiar aquí la dll "b3d.dll" y el fichero "blitz3dsdk.bi" de mi versión blitz3d para freebasic -> https://github.com/jepalza/FB_BLITZ3D  

![ejemplo 1](https://github.com/jepalza/FB_PHYSICS2D/blob/main/salida/1.png)
![ejemplo 2](https://github.com/jepalza/FB_PHYSICS2D/blob/main/salida/2.png)
