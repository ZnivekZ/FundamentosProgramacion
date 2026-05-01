program ProyFinal;

uses
  crt;

const
  //sendas de archivos .dat
  AVACIN = 'Vacunas.Dat';
  AAPVACIN = 'VacAplicadas.Dat';
  //senda de volcado de pantalla a archivo
  ASCR2FILE = 'pantalla.txt';
  //cantidad maxima de vacunas
  CVACMAX = 20;

type
  // definiciones auxiliares de string de N caracteres
  St4 = string[4];
  St8 = string[8];
  St15 = string[15];

  // estructuras de Aplicaciones
  TRAplic = record
    CentroVac, CodVac, Id: St4;
    Fecha: St8;
    DosisAplic: byte;
  end;

  // estructura de Vacuna
  TRVac = record
    CodVac: St4;
    Nombre: St15;
    Dosis: byte;
  end;

  // archivo tipo "Aplicacion" y "Vacuna"
  ArAplic = file of TRAplic;
  ArVac = file of TRVac;

  // arreglo de vacunas
  TVVac = array[1..CVACMAX] of TRVac;
  TVVacLista = array[1..CVACMAX] of word;

//--------------------------------------//
// Carga de lista de Vacunas en arreglo //
//--------------------------------------//
procedure RegistroVac(var Vacunas: TVVac; var N: byte);
var
  Arch: ArVac;
begin
  Assign(Arch, AVACIN);
  Reset(Arch);
  N := 0;
  while not EOF(Arch) do
  begin
    N := N + 1;
    read(Arch, Vacunas[N]);
  end;
  Close(Arch);
end;

//--------------------------------------//
//    Busqueda de Vacunas en arreglo    //
//--------------------------------------//
function BusquedaVac(VacAct: St4; Vacunas: TVVac; N: byte): byte;
begin
  //recorremos arreglo hasta encontrar
  while (N<>0) and (VacAct <> Vacunas[N].CodVac)  do
    N := N - 1;
  BusquedaVac := N; // devolvemos indice
end;
//--------------------------------------//

//--------------------------------------//
//       Ordenamiento de Vacunas        //
//--------------------------------------//
procedure SortVac(var Vacunas: TVVac; N: byte; var vacTotal: TVVacLista);
var
 i,k:byte;
 tempA:word;
 tempB:TRVac;
begin
	for i:=1 to N-1 do begin
        for k:=i+1 to N do begin
            if vacTotal[i] > vacTotal[k] then begin
			   //acomodamos indices de mayor a menor
               tempA:=vacTotal[i];
               vacTotal[i]:=vacTotal[k];
               vacTotal[k]:=tempA;
			   //sincronizamos indice en lista
			   tempB:=Vacunas[i];
               Vacunas[i]:=Vacunas[k];
               Vacunas[k]:=tempB;
            end;
        end;
    end;
end;
//--------------------------------------//


procedure Listado(var Aplicadas: ArAplic; Vacunas: TVVac; N: byte);
var
  CentAct, VacAct: St4;
  VacMax : St15;
  FechAct: St8;
  CDosisAplic, CUltDosis, CDosisMax: word;
  R1: TRAplic;
  R2: TRVac;
  Pos, UltDosisAct: byte;
  salida: Text; // salida de pantalla a archivo
  vacTotal: TVVacLista; //arreglo cantidad max de vacunas
begin
  //inicializamos acumulador de dosis aplicadas
  for Pos := 1 to N do
    vacTotal[Pos] := 0;

  //inicializamos archivo de salida de pantalla
  Assign(salida, ASCR2FILE);
  Reset(salida);
  ReWrite(salida);

  //reiniciamos el indice del archivo "aplicadas"
  Reset(Aplicadas);

  writeln('Secretaria de Salud Argentina: Control de Vacunas');
  writeln(salida, 'Secretaria de Salud Argentina: Control de Vacunas');
  //primera lectura de "aplicadas"
  read(Aplicadas, R1);
  while not EOF(Aplicadas) do
  begin
    writeln('-------------------------------------');
    writeln(salida, '-------------------------------------');
    writeln('Centro: ', R1.CentroVac);
    writeln(salida, 'Centro: ', R1.CentroVac);
    CentAct := R1.CentroVac;
    while (CentAct = R1.CentroVac) do
    begin
      writeln('Fecha: ', R1.Fecha);
      writeln(salida, 'Fecha: ', R1.Fecha);
      FechAct := R1.Fecha;
      CDosisMax := 0;
      VacMax := '';
      writeln('Vacuna         Cant. Dosis aplicadas     Cant. Ultima dosis');
      writeln(salida, 'Vacuna         Cant. Dosis aplicadas     Cant. Ultima dosis');
      while (CentAct = R1.CentroVac) and (FechAct = R1.Fecha) do
      begin
        VacAct := R1.CodVac;
        Pos := BusquedaVac(VacAct, Vacunas, N);
        R2 := Vacunas[Pos];
        UltDosisAct := R2.Dosis;
        CDosisAplic := 0;
        CUltDosis := 0;
        while (CentAct = R1.CentroVac) and (FechAct = R1.Fecha) and (VacAct = R1.CodVac) do
        begin
          CDosisAplic := CDosisAplic + 1;
          if R1.DosisAplic = UltDosisAct then
            CUltDosis := CUltDosis + 1;
          read(Aplicadas, R1);
        end;
        writeln(R2.Nombre, '      ', CDosisAplic: 5, '                   ', CUltDosis: 5);
        writeln(salida, R2.Nombre, '      ', CDosisAplic: 5, '                   ', CUltDosis: 5);

        //sumamos las aplicaciones de vacunas de un mismo tipo
        vacTotal[Pos] := vacTotal[Pos] + CDosisAplic;
        if CDosisAplic > CDosisMax then
        begin
          CDosisMax := CDosisAplic;
		  //buscamos en la lista de vacunas la posicion donde es igual al id obtenido
          VacMax := R2.Nombre;
        end;
      end;
      writeln('Vacuna con mayor cantidad de dosis aplicadas: ', VacMax);
	  writeln('');
      writeln(salida, 'Vacuna con mayor cantidad de dosis aplicadas: ', VacMax);
	  writeln(salida, '');
    end;
  end;

  //ordenamos las vacunas en orden descendente
  SortVac(Vacunas, N, vacTotal);
  //listamos
  writeln('Vacuna         Cant. Total Dosis');
  writeln(salida, 'Vacuna         Cant. Total Dosis');
  for Pos := 1 to N do
  begin
    writeln(Vacunas[Pos].Nombre, '      ', vacTotal[Pos]: 5);
    writeln(salida, Vacunas[Pos].Nombre, '      ', vacTotal[Pos]: 5);
  end;

  Close(salida);
  Close(Aplicadas);
end;

//--------------------------------------//
var
  Aplicadas: ArAplic;
  Vacunas: TVVac;
  TVVacN: byte;
begin
  Assign(Aplicadas, AAPVACIN);
  Reset(Aplicadas);
  RegistroVac(Vacunas, TVVacN);
  Listado(Aplicadas, Vacunas, TVVacN);
  readkey;
end.
