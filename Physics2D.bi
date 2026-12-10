#inclib "Physics"

Declare Sub UpdatePhysics stdcall Alias "UpdatePhysics"(Byval dt As Single )
Declare Sub UpdatePhysicsSP stdcall Alias "UpdatePhysicsSP"(Byval dt As Single )

' Corobka: caja en ruso, pero mal escrito, deberia ser KOROBKA, fijo que el ruso que lo hizo, transcribio mal lo leido
Declare Function Corobka stdcall Alias "Corobka"(Byval x1 As Single ,Byval x2 As Single ,Byval y1 As Single ,Byval y2 As Single ,Byval e As Single ,Byval mu As Single ) As Long

Declare Function AddBox stdcall Alias "AddBox"(Byval x As Single ,Byval y As Single ,Byval w As Single ,Byval h As Single ,Byval mass As Single ,Byval e As Single ,Byval u As Single ) As Long
Declare Function AddCircle stdcall Alias "AddCircle"(Byval x As Single ,Byval y As Single ,Byval radius As Single ,Byval mass As Single ,Byval e As Single ,Byval u As Single ) As Long
Declare Function AddBody stdcall Alias "AddBody"(Byval x As Single ,Byval y As Single ,Byval mass As Single ,Byval e As Single ,Byval u As Single ) As Long
Declare Sub DeleteBody stdcall Alias "DeleteBody"(Byval body As Long )

Declare Function AddShape stdcall Alias "AddShape"(Byval body As Long ) As Long
Declare Sub ShapeAddVertex stdcall Alias "ShapeAddVertex"(Byval body As Long ,Byval x As Single ,Byval y As Single )
Declare Function AddShapeCircle stdcall Alias "AddShapeCircle"(Byval body As Long ,Byval x As Single ,Byval y As Single ,Byval radius As Single ) As Long

Declare Function ReturnShape stdcall Alias "ReturnShape"(Byval body As Long ) As Long

Declare Sub BodySetMagnet stdcall Alias "BodySetMagnet"(Byval body As Long )
Declare Function BodyGetEnable stdcall Alias "BodyGetEnable"(Byval body As Long ) As Long
Declare Function BodyGetSleep stdcall Alias "BodyGetSleep"(Byval body As Long ) As Long
Declare Function BodyGetCollisionGroup stdcall Alias "BodyGetCollisionGroup"(Byval body As Long ) As Long
Declare Function BodyGetGroupSleep stdcall Alias "BodyGetGroupSleep"(Byval body As Long ) As Long
Declare Function CountContacts stdcall Alias "CountContacts"( ) As Long
Declare Sub GetContacts stdcall Alias "GetContacts"(Byval bank As Long Ptr)

Declare Function BodyX stdcall Alias "BodyX"(Byval body As Long ) As Single
Declare Function BodyY stdcall Alias "BodyY"(Byval body As Long ) As Single
Declare Function BodyAngle stdcall Alias "BodyAngle"(Byval body As Long ) As Single
Declare Function BodyGetMass stdcall Alias "BodyGetMass"(Byval body As Long ) As Single

Declare Function BodyVelX stdcall Alias "BodyVelX"(Byval body As Long ) As Single
Declare Function BodyVelY stdcall Alias "BodyVelY"(Byval body As Long ) As Single
Declare Function BodyVelAngular stdcall Alias "BodyVelAngular"(Byval body As Long ) As Single

Declare Sub LVelocityBody stdcall Alias "LVelocityBody"(Byval body As Long ,Byval vx As Single ,Byval vy As Single )
Declare Sub AVelocityBody stdcall Alias "AVelocityBody"(Byval body As Long ,Byval w As Single )

Declare Sub PositionBody stdcall Alias "PositionBody"(Byval body As Long ,Byval x As Single ,Byval y As Single )
Declare Sub RotateBody stdcall Alias "RotateBody"(Byval body As Long ,Byval a As Single )
Declare Function PointBody stdcall Alias "PointBody"(Byval x As Single ,Byval y As Single ) As Long
Declare Function BodySetMass stdcall Alias "BodySetMass"(Byval body As Long ,Byval mass As Single ) As Single

Declare Function GravityX stdcall Alias "GravityX"( ) As Single
Declare Function GravityY stdcall Alias "GravityY"( ) As Single
Declare Sub SetGravity stdcall Alias "SetGravity"(Byval gx As Single ,Byval gy As Single )

Declare Function BodyGetShape stdcall Alias "BodyGetShape"(Byval body As Long ) As Long
Declare Function GetNextShape stdcall Alias "GetNextShape"(Byval body As Long ) As Long
Declare Function ShapeLVertexX stdcall Alias "ShapeLVertexX"(Byval shape As Long ,Byval n As Long ) As Single
Declare Function ShapeLVertexY stdcall Alias "ShapeLVertexY"(Byval shape As Long ,Byval n As Long ) As Single
Declare Function ShapeGVertexX stdcall Alias "ShapeGVertexX"(Byval shape As Long ,Byval n As Long ) As Single
Declare Function ShapeGVertexY stdcall Alias "ShapeGVertexY"(Byval shape As Long ,Byval n As Long ) As Single
Declare Function ShapeCountVertex stdcall Alias "ShapeCountVertex"(Byval shape As Long ) As Long

Declare Function CreateNonConvex stdcall Alias "CreateNonConvex"(Byval x As Single ,Byval y As Single ,Byval mas As Single ,Byval e As Single ,Byval u As Single ) As Long
Declare Sub NonConvexAddVertex stdcall Alias "NonConvexAddVertex"(Byval x As Single ,Byval y As Single )
Declare Sub ReturnNonConvex stdcall Alias "ReturnNonConvex"(Byval body As Long ,Byval MinLength As Single ,Byval MinNapr As Single )

Declare Function AddMJoint stdcall Alias "AddMJoint"(Byval body As Long ,Byval x As Single ,Byval y As Single ) As Long
Declare Function GetMJointX stdcall Alias "GetMJointX"(Byval joint As Long ) As Single
Declare Function GetMJointY stdcall Alias "GetMJointY"(Byval joint As Long ) As Single
Declare Sub SetMJoint stdcall Alias "SetMJoint"(Byval joint As Long ,Byval x As Single ,Byval y As Single )
Declare Sub DeleteMJoint stdcall Alias "DeleteMJoint"(Byval joint As Long )

Declare Sub SetSolverIters stdcall Alias "SetSolverIters"(Byval n As Long )
Declare Sub SetSplitImpulseIters stdcall Alias "SetSplitImpulseIters"(Byval n As Long )
