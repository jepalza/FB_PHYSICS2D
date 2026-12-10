#include "blitz3dsdk.bi"
#include "Physics2D.bi"

Declare Function CreateQuad(texture As Long =0) As Long
Declare function CreateStack(size as Long) as Long

' esto es para freebasic
bbBeginBlitz3D()
bbSetBlitz3DDebugMode(1)

Const WidthS=1280
Const HeightS=960

Type body
	as Long b,m
End Type

'Dim ColorBody(100,2)

bbGraphics3D WidthS,HeightS,32,2

randomize timer

var cam=bbCreateCamera()
bbCameraRange cam,0.01,1000000
bbPositionEntity cam,0,0,-30
bbCameraClsColor cam,255,255,255
var light=bbCreateLight()
bbPositionEntity light,-10,-10,-10
var texfon=bbLoadTexture("media/fon.jpg")
Dim Shared texbox As Long 
	texbox=bbLoadTexture("media/box.jpg")
Dim Shared texcircle As Long 
	texcircle=bbLoadTexture("media/circle.png",2)
var screens=createquad(texfon)
'EntityAlpha screen,0
bbEntityPickMode screens,2
bbScaleMesh screens,1000,1000,1
bbCameraPick cam,WidthS,0
Corobka(-bbPickedX(),bbPickedX(),-bbPickedY(),bbPickedY(),0,0.5)
bbScaleMesh screens,Abs(bbPickedX())*0.002,Abs(bbPickedY())*0.002,1

dim shared as body cuerpos(1000)

var elementos=CreateStack(20)

For i as Long=0 to 15
	elementos+=1
	cuerpos(elementos).b=AddCircle(24,i*2.5-20,1,1,0,0.5)
	'DebugLog(BodyGetCollisionGroup(cuerpos(i).b))
	cuerpos(elementos).m=CreateQuad(texcircle)
	If (int(rnd(1)*5)+1)=4 Then
		BodySetMagnet(cuerpos(elementos).b)
		bbEntityColor cuerpos(elementos).m,200,200,255
	EndIf
	bbScaleEntity cuerpos(elementos).m,2,2,1
Next


var dt =1.0/60
var mousejoint=-1

' -------------------------------------------

do
If bbMouseHit(1) Then
	bbCameraPick cam,bbMouseX(),bbMouseY()
	var sx =bbPickedX()
	var sy =bbPickedY()
	var jointbody=PointBody(sx,sy)
	If jointbody>=0 Then
		mousejoint=AddMJoint(jointbody,sx,sy)
	Else
		mousejoint=-1
	EndIf
ElseIf bbMouseDown(1) Then
	bbCameraPick cam,bbMouseX(),bbMouseY()
	SetMJoint(mousejoint,bbPickedX(),bbPickedY())
Else
	If mousejoint>=0 Then
		DeleteMJoint(mousejoint)
	EndIf
EndIf
UpdatePhysicsSP(dt)
For i as long = 1 to elementos
	'dim as body b=cuerpos(i)
	dim as long b=cuerpos(i).b
	dim as long m=cuerpos(i).m
	bbPositionEntity m,BodyX(b),BodyY(b),0
	bbRotateEntity m,0,0,BodyAngle(b)
	'group=BodyGetCollisionGroup(b)
	If BodyGetSleep(b)=1 Then
		'bbEntityColor m,ColorBody(group,0),ColorBody(group,1),ColorBody(group,2)
		bbEntityAlpha m,0.5
	Else
		'bbEntityColor m,ColorBody(group,0),ColorBody(group,1),ColorBody(group,2)
		bbEntityAlpha m,1
	EndIf
	'DebugLog(BodyGetGroupSleep(b.b))
Next
'DebugLog("=====")
bbUpdateWorld
bbRenderWorld
bbFlip 1
loop Until bbKeyHit(1)
End

function CreateQuad(texture As Long =0) as Long
	var me=bbCreateMesh()
	var sme1=bbCreateSurface(me)
	var ver1=bbAddVertex(sme1,-0.5,0.5,0,0,0)
	var ver3=bbAddVertex(sme1,-0.5,-0.5,0,0,1)
	var ver4=bbAddVertex(sme1,0.5,-0.5,0,1,1)
	var ver2=bbAddVertex(sme1,0.5,0.5,0,1,0)
	bbAddTriangle(sme1,ver1,ver2,ver3)
	bbAddTriangle(sme1,ver2,ver4,ver3)
	bbEntityFX me,1
	If texture=0 Then
	Else
		bbEntityTexture me,texture
	EndIf
	Return me
End function

function CreateStack(size As Long) as long
	var CubeSize  = 1
	var Spacing  = 0.01
	var pos_y = CubeSize
	var Offset = -size * (CubeSize * 2.0 + Spacing) * 0.5
	'var kil=0
	'var k=0
	var n=0 ' elementos qeu se van creando
	While size
		For i as Long=0 To size-1
			n=n+1
			'dim as body b'=new body
			var Pos_x = Offset + i * (CubeSize * 2.0 + Spacing)
			cuerpos(n).b=AddBox(pos_x-2 ,pos_y-20 ,CubeSize*2,CubeSize*2 ,1,0,0.5)
   			cuerpos(n).m = CreateQuad(texbox)
			If (int(rnd(1)*size)+1)=4 Then
				BodySetMagnet(cuerpos(n).b)
				bbEntityColor cuerpos(n).m,200,200,255
			EndIf
			RotateBody(cuerpos(n).b,0)
			bbScaleEntity cuerpos(n).m, CubeSize*2 ,CubeSize*2 ,CubeSize*(Rnd(1))
			'kil=kil+1
			'k=k+1
			If (int(rnd(1)*15)+1)=4 Then
				'BodySetMass(cuerpos(n).b,0)
			EndIf
		Next
		Offset = Offset+CubeSize
		pos_y =  pos_y +(CubeSize * 2.0 + Spacing)
		size=size-1
	Wend
	'Dim Shared ColorBody(n As Long ,2)
	'SeedRnd MilliSecs()
	'For i=0 To n
	'	ColorBody(i,0)=Rand(0,255)
	'	ColorBody(i,1)=Rand(0,255)
	'	ColorBody(i,2)=Rand(0,255)
	'Next
	return n
End function
