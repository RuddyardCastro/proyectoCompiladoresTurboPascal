
/* --------------------------Codigo de Usuario----------------------- */
package ejemplocup;

import java_cup.runtime.*;
import java.io.Reader;
      
%% //inicio de opciones
   
/* ------ Seccion de opciones y declaraciones de JFlex -------------- */  
   
/* 
    Cambiamos el nombre de la clase del analizador a Lexer
*/
%class AnalizadorLexico

/*
    Activar el contador de lineas, variable yyline
    Activar el contador de columna, variable yycolumn
*/
%line
%column
    
/* 
   Activamos la compatibilidad con Java CUP para analizadores
   sintacticos(parser)
*/
%cup
   
/*
    Declaraciones

    El codigo entre %{  y %} sera copiado integramente en el 
    analizador generado.
*/
%{
    /*  Generamos un java_cup.Symbol para guardar el tipo de token 
        encontrado */
    private Symbol symbol(int type) {
        return new Symbol(type, yyline, yycolumn);
    }
    
    /* Generamos un Symbol para el tipo de token encontrado 
       junto con su valor */
    private Symbol symbol(int type, Object value) {
        return new Symbol(type, yyline, yycolumn, value);
    }
%}
   

/*
    Macro declaraciones
  
    Declaramos expresiones regulares que despues usaremos en las
    reglas lexicas.
*/
   
/*  Un salto de linea es un \n, \r o \r\n dependiendo del SO   */
Salto = \r|\n|\r\n
   
/* Espacio es un espacio en blanco, tabulador \t, salto de linea 
    o avance de pagina \f, normalmente son ignorados */
Espacio     = {Salto} | [ \t\f]
   
/* EXPRESIONES REGULARES */
Entero = 0 | [1-9][0-9]*
Identificador =[a-zA-Z][A-Za-z0-9]* 
NumReal=({Entero}+) "." ({Entero}*)





%% //fin de opciones
/* -------------------- Seccion de reglas lexicas ------------------ */
   
/*
   Esta seccion contiene expresiones regulares y acciones. 
   Las acciones son código en Java que se ejecutara cuando se
   encuentre una entrada valida para la expresion regular correspondiente */
   
   /* YYINITIAL es el estado inicial del analizador lexico al escanear.
      Las expresiones regulares solo serán comparadas si se encuentra
      en ese estado inicial. Es decir, cada vez que se encuentra una 
      coincidencia el scanner vuelve al estado inicial. Por lo cual se ignoran
      estados intermedios.*/
   
<YYINITIAL> {
    
    /* 1. ESPACIOS: Siempre primero para "limpiar" el camino del scanner */
    {Espacio}           { /* ignora el espacio */ } 

    /* 2. PALABRAS RESERVADAS: Deben ir ANTES que los identificadores */
    "PROGRAM" | "program"  { System.out.print(" PROGRAM ");
                             return symbol(sym.NPROGRAM); }

    "BEGIN" | "begin"      { System.out.print(" BEGIN ");
                             return symbol(sym.BEGIN); }

    "END" | "end"          { System.out.print(" END ");
                             return symbol(sym.END); }

    "WRITELN" | "writeln"  { System.out.print(" WRITELN ");
                             return symbol(sym.WRITELN); }

    "USES" | "uses"        { System.out.print(" USES ");
                             return symbol(sym.RUSE); }

    "CRT" | "crt"          { System.out.print(" CRT ");
                             return symbol(sym.CRT); }


    "READKEY" | "readkey"  { System.out.print(" READKEY ");
                         return symbol(sym.READKEY); }

    /* 3. OPERADORES Y SÍMBOLOS: Individuales */
    "+"                    { System.out.print(" + ");
                             return symbol(sym.OP_SUMA); }

    ";"                    { System.out.print(" ; ");
                             return symbol(sym.PUNTOYCOMA); }

    "."                    { System.out.print(" . ");
                             return symbol(sym.PUNTO); }

    "("                    { System.out.print(" ( ");
                             return symbol(sym.PAR_A); }

    ")"                    { System.out.print(" ) ");
                             return symbol(sym.PAR_C); }

    "'"                    { System.out.print(" ' ");
                             return symbol(sym.COMILLA); }

    /* 4. LITERALES: Cadenas de texto */
    "'" [^']* "'"          { System.out.print(" CADENA "); 
                             return symbol(sym.LITERAL_STR, yytext()); }

    /* 5. EXPRESIONES REGULARES: Identificadores y Números (Al final) */
    
    /* Si es un identificador, verificamos que no sea una palabra reservada 
       poniéndolo debajo de ellas */
    {Identificador}        { System.out.print(" ID:" + yytext() + " "); 
                             return symbol(sym.ID, yytext()); }

    {Entero}               { System.out.print(" " + yytext() + " "); 


/*Se cambio por que esta programa usa un java 7 y da un error pero es mas moderno value of */

                             return symbol(sym.ENTERO, Integer.valueOf(yytext())); }

    {NumReal}              { System.out.print(" " + yytext() + " "); 
                             return symbol(sym.NUREAL, Float.valueOf(yytext())); }
}

/* Si el token contenido en la entrada no coincide con ninguna regla
    entonces se marca un token ilegal */
[^]                    { throw new Error("Caracter ilegal <"+yytext()+">"); }
