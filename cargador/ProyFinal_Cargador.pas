Program ProyFinal_Cargador;
Uses crt;
Const
 AVACIN = 'VacTEXT.txt';
 AVACOUT = 'Vacunas.Dat';
 AAPVACIN = 'VacAplicTEXT.txt';
 AAPVACOUT = 'VacAplicadas.Dat';
Type
   St4=String[4];
   St8=String[8];
   St15=String[15];
   TRAplic=Record
           CentroVac,CodVac,Id:St4;
           Fecha:St8;
           DosisAplic:Byte;
   End;
   TRVac=Record
         CodVac:St4;
         Nombre:St15;
         Dosis:Byte;
   End;
   ArAplic=File of TRAplic;
   ArVac=File of TRVac;
Var
   Aplicadas:ArAplic;
   Vacunas:ArVac;
//--------------------------------------//
function existe(var Arch:text):boolean;
begin
existe:=true;
{$i-}
Reset(Arch);
{$i+}
if IoResult<>0 then
 existe:=false;
end;

Procedure RegistroVac(Var Vacunas:ArVac);
Var
  Arch:Text;
  R:TRVac;
  Esp:Char;
Begin
    Assign(Arch, AVACIN); 
    if existe(Arch)= true then 
    begin
     ReWrite(Vacunas);
     While not EoF(Arch) do
          Begin
              Readln(Arch,R.CodVac,R.Dosis,Esp,R.Nombre);
              Write(Vacunas,R);
          End;
     Close(Arch);
     Close(Vacunas);
    end
   else
    write('el archivo no existe');
End;

Procedure RegistroVacAplic(Var Aplicadas:ArAplic);
Var
  Arch:Text;
  R:TRAplic;
  Esp:Char;
Begin
    Assign(Arch, AAPVACIN);
    if existe(Arch)= true then 
    begin
     ReWrite(Aplicadas);
     While not EoF(Arch) do
          Begin
              Readln(Arch,R.CentroVac,Esp,R.Fecha,Esp,R.CodVac,Esp,R.Id,R.DosisAplic);
              Write(Aplicadas,R);
          End;
     R.CentroVac:='ZZZZ';
     Write(Aplicadas,R);
     Close(Arch);
     Close(Aplicadas);
    end
   else 
     write('el archivo no existe');
End;

//--------------------------------------//
Begin
    Assign(Aplicadas, AAPVACOUT);
    Assign(Vacunas, AVACOUT);
    RegistroVac(Vacunas);
    RegistroVacAplic(Aplicadas);
End.









