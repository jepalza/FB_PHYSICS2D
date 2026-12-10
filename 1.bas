#include "blitz3dsdk.bi"
#include "Physics2D.bi"

     '"Boton izquierdo sin soltar, SIEMPRE a derechas, dibuja forma"   
     '"Boton derecho permite mover las formas"   
     '"Boton del medio las borra"  

function rand(a as long, b as long) as long
    Return int( (rnd()*(b-a))+0.5 ) +a
end function


' esto es para freebasic
bbBeginBlitz3D()
bbSetBlitz3DDebugMode(0)

Const WidthS=1024
Const HeightS=768

Type body
	as long b,m
End Type

Type Vec2d
	as single x,y
End Type

Declare Function CreateQuad(texture As Long =0) As Long
Declare Function MeshNonConvex(body as long) as long
Declare sub CreateWall(size as long)

dim shared as body cuerpos(1000)
dim shared as long elementos
dim shared as Vec2D vectores(1000)
dim shared as long vector2d

bbGraphics3D WidthS,HeightS,32,2
randomize timer

var cam=bbCreateCamera()
bbCameraRange cam,0.01,1000000
bbPositionEntity cam,0,0,-30
bbCameraClsColor cam,255,255,255
var light=bbCreateLight()
bbPositionEntity light,-10,-10,-10
var screens=createquad()
bbEntityAlpha screens,0
bbScaleMesh screens,2000,2000,1
bbEntityPickMode screens,2
bbCameraPick cam,WidthS,0
Corobka(-bbPickedX(),bbPickedX(),-bbPickedY(),bbPickedY(),0,0.5)
var wframe=0
var md=0
'var md2=0
var draws=0
var prevx=0
var prevy=0

' crea un muro aleatorio
createwall(10)

	' envio el texto a la consola como ayuda
	print "Boton izquierdo sin soltar, SIEMPRE a derechas, dibuja forma"   
    print "Boton derecho permite mover las formas"   
    print "Boton del medio las borra"  
	
'SetGravity(0,0)
var mousejoint=-1
do
    If bbMouseHit(2) then ' boton derecho permite arrastrar los ya creados
        bbCameraPick cam,bbMouseX(),bbMouseY()
        var sx=bbPickedX()
        var sy=bbPickedY()
        var jointbody=PointBody(sx,sy)
        If jointbody>=0 then
            mousejoint=AddMJoint(jointbody,sx,sy)
        Else
            mousejoint=-1
        EndIf
    ElseIf bbMouseDown(2) then
        bbCameraPick cam,bbMouseX(),bbMouseY()
        SetMJoint(mousejoint,bbPickedX(),bbPickedY())
    Else
        If mousejoint>=0 then
            DeleteMJoint(mousejoint)
        EndIf
    EndIf
    If bbKeyHit(62) Then wframe=1-wframe
    bbWireFrame wframe
    If bbMouseDown(1) then ' boton izquierdo dibuja elementos
        If md=0 then
            md=1
            vector2d=1
            vectores(vector2d).x=bbMouseX()
            vectores(vector2d).y=bbMouseY()
            prevx=vectores(vector2d).x
            prevy=vectores(vector2d).y
        Else
            If Sqr((bbMouseX()-prevx)*(bbMouseX()-prevx)+(bbMouseY()-prevy)*(bbMouseY()-prevy))>=8 then
                vector2d+=1
                vectores(vector2d).x=bbMouseX()
                vectores(vector2d).y=bbMouseY()
                prevx=vectores(vector2d).x
                prevy=vectores(vector2d).y
            EndIf
            draws=1
        EndIf
    ElseIf md=1 then
        draws=0
        md=0
        var sx=0
        var sy=0
        var n=0
        For i as long=1 to vector2d 'vectores(vector2d).Vec2d=Each Vec2d
            sx=sx+vectores(i).x
            sy=sy+vectores(i).y
            n=n+1
        Next
        sx=sx/n
        sy=sy/n
        bbCameraPick cam,sx,sy
        sx=bbPickedX()
        sy=bbPickedY()
        var tempbody=CreateNonConvex(sx,sy,1,0,0.5)
        For i as long=1 to vector2d 'For vectores(vector2d).Vec2d= Each Vec2d 
            bbCameraPick cam,vectores(i).x,vectores(i).y
            NonConvexAddVertex(bbPickedX(),bbPickedY())
            'Delete p
        Next
        elementos+=1
        cuerpos(elementos).b=tempbody
        ReturnNonConvex(tempbody,0.5,0.03)
        cuerpos(elementos).m=MeshNonConvex(tempbody)
        'var temp=cuerpos(elementos).m ' no parece ser necesario
    Else
        If bbMouseHit(3) then ' boton central borra elementos 
            bbCameraPick cam,bbMouseX(),bbMouseY()
            var bdy=PointBody(bbPickedX(),bbPickedY())
            If bdy>0 then
                For i as long=1 to elementos 'For cuerpos(elementos).body=Each body
                    If bdy=cuerpos(i).b then
                        DeleteBody bdy
                        bbFreeEntity cuerpos(i).m
						' desplaza la matriz para rellenar el hueco dejado por el objeto borrado
						for f as long = i to elementos
							cuerpos(i).m=cuerpos(i+1).m
							cuerpos(i).b=cuerpos(i+1).b
						next
						cuerpos(elementos).m=0
						cuerpos(elementos).b=0
                        elementos-=1
						exit for
                    EndIf
                Next
            EndIf
        EndIf
        UpdatePhysics(1.0/60.0)
    EndIf
    For i as long=1 to elementos 'For cuerpos(elementos).body=Each body
		bbPositionEntity cuerpos(i).m,BodyX(cuerpos(i).b),BodyY(cuerpos(i).b),0
		bbRotateEntity cuerpos(i).m,0,0,BodyAngle(cuerpos(i).b)
    Next
    
    bbColor 0,0,0

    bbUpdateWorld()
    bbRenderWorld()


	 ' NOTA IMPORTANTE!!! los textos hacen que vaya el TRIPLE de lento !!!!!
     'bbText 10,10,"Boton izquierdo sin soltar, SIEMPRE a derechas, dibuja forma"   
     'bbText 10,20,"Boton derecho permite mover las formas"   
     'bbText 10,30,"Boton del medio las borra"  
	
    If draws=1 then
        var px=0
        var py=0
        var fx=0
        var fy=0
        bbColor 0,0,0
        For i as long=1 to vector2d 'For vectores(vector2d).Vec2d=Each Vec2d
            If px<>0 And py<>0 then
                bbLine px,py,vectores(i).x,vectores(i).y
            Else
                fx=vectores(i).x
                fy=vectores(i).y
            EndIf
            px=vectores(i).x
            py=vectores(i).y
        Next
        bbLine px,py,fx,fy
    EndIf
	
    bbFlip 1
		
loop Until bbKeyHit(1)
End

Function CreateQuad(texture as long=0) as long
	var me=bbCreateMesh()
	var sme1=bbCreateSurface(me)
	var ver1=bbAddVertex(sme1,-0.05,0.05,0,0,0)
	var ver3=bbAddVertex(sme1,-0.05,-0.05,0,0,1)
	var ver4=bbAddVertex(sme1,0.05,-0.05,0,1,1)
	var ver2=bbAddVertex(sme1,0.05,0.05,0,1,0)
	bbAddTriangle(sme1,ver1,ver2,ver3)
	bbAddTriangle(sme1,ver2,ver4,ver3)
	bbEntityFX me,1
	If texture=0 then
	Else
		bbEntityTexture me,texture
	EndIf
	Return me
End Function

Function MeshNonConvex(body as long) as long
	var errors=0.0
	var shape=BodyGetShape(body)
	var mesh=bbCreateMesh()
	var surf=bbCreateSurface(mesh)
	While shape>0
		var cv=bbCountVertices(surf)-1
		var v1=-1
		For i as long=0 To cv
			If Abs(bbVertexX(surf,i)-ShapeLVertexX(shape,0))<=errors And Abs(bbVertexY(surf,i)-ShapeLVertexY(shape,0))<=errors then
				v1=i
				Exit for
			EndIf
		Next
		If v1<0 then
			v1=bbAddVertex(surf,ShapeLVertexX(shape,0),ShapeLVertexY(shape,0),0)
		EndIf
		var v2=-1
		For i as long=0 To cv
			If Abs(bbVertexX(surf,i)-ShapeLVertexX(shape,1))<=errors And Abs(bbVertexY(surf,i)-ShapeLVertexY(shape,1))<=errors then
				v2=i
				Exit for
			EndIf
		Next
		If v2<0 then
			v2=bbAddVertex(surf,ShapeLVertexX(shape,1),ShapeLVertexY(shape,1),0)
		EndIf
		var v3=-1
		For i as long=0 To cv
			If Abs(bbVertexX(surf,i)-ShapeLVertexX(shape,2))<=errors And Abs(bbVertexY(surf,i)-ShapeLVertexY(shape,2))<=errors then
				v3=i
				Exit for
			EndIf
		Next
		If v3<0 then
			v3=bbAddVertex(surf,ShapeLVertexX(shape,2),ShapeLVertexY(shape,2),0)
		EndIf
		bbAddTriangle(surf,v1,v2,v3)
		shape=GetNextShape(shape)
	Wend
	
	bbEntityColor mesh,Rand(0,255),Rand(0,255),Rand(0,255)
	bbEntityFX mesh,17
	Return mesh
End Function

sub CreateWall(size as long)
	var CubeSize = 2
	var Spacing = 0.01
	For i as long=0 To (size-1)
		For j as long=0 To (size-1)
			elementos+=1
			cuerpos(elementos).b = AddBox(i*(CubeSize+Spacing),j*(CubeSize+Spacing)+8  ,CubeSize,CubeSize ,1,0,0.5)
   			cuerpos(elementos).m = bbCreateCube()
			RotateBody(cuerpos(elementos).b,3)
			bbScaleEntity cuerpos(elementos).m, CubeSize*0.5 ,CubeSize*0.5 ,CubeSize*Rnd(1)*0.5
			bbEntityColor cuerpos(elementos).m,Rand(0,255),Rand(0,255),Rand(0,255)
		Next
	Next
End sub