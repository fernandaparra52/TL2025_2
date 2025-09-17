/*
    NOMBRES COMPLETOS ORDENADOS POR PRIMER APELLIDO EN MAYUSCULAS
*/

package act4;

import java_cup.runtime.Symbol;
%%

%public
%class Lexico
%unicode
%line
%column
%cup


%{
    public Symbol simbolo(int tipo, Object valor)
    {
        return new Symbol(tipo, (yyline+1), (yycolumn+1), valor);
    }
%}


%%
/* PALABRAS RESERVADAS */
/* TIPOS DE DATOS */
int        { 
                return simbolo(sym.INT, yytext()); 
            }
long        { 
                return simbolo(sym.LONG, yytext()); 
            }
float      { 
                return simbolo(sym.FLOAT, yytext()); 
            }
double     { 
                return simbolo(sym.DOUBLE, yytext()); 
            }
char       { 
                return simbolo(sym.CHAR, yytext());
            }
boolean    { 
                return simbolo(sym.BOOLEAN, yytext());
            }
byte       { 
                return simbolo(sym.BYTE, yytext()); 
            }



/* SIMBOLOS */
";" {
        return simbolo(sym.PUNTO_COMA, yytext());
    }
"=" {
        return simbolo(sym.ASIGNACION, yytext());
    }
"," {
        return simbolo(sym.COMA, yytext());
    }

/* ECPRESIONES REGURALES  */
[ \t\n\r]+  { /* Ignorar espacios en blanco */ }

[a-zA-Z_][a-zA-Z0-9_]*  
            { 
                return simbolo(sym.IDENTIFICADOR, yytext()); 
            }

-?\d+       { 
                return simbolo(sym.VALOR_ENTERO, yytext());
            }

\".* { 
        System.err.println("Error léxico: cadena no cerrada en línea "+(yyline+1)+", columna "+(yycolumn+1));
}


/*  ERRORES   */

[0_9][a-zA-Z0-9_]*  { System.out.print("Linea:"+(yyline+1)+", Columna:"+(yycolumn+1)+"\t");
                System.out.println(yytext()+" -> ERROR NO DEBE DE INICAR CON DIGITO ");                
                
            }

.           { 
                System.out.print("Linea:"+(yyline+1)+", Columna:"+(yycolumn+1)+"\t");
                System.out.println(yytext()+" -> ERROR Token no reconocido");                 
            }

