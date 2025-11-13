%{
#include <stdio.h>
%}

NOMBRE      [0-9]+
MOT         [a-zA-Z][a-zA-Z0-9]*

%%
{NOMBRE}    { printf("Nombre: '%s' (taille: %d)\n", yytext, yyleng); }
{MOT}       { printf("Mot: '%s' (taille: %d)\n", yytext, yyleng); }
[ \t\n]+    { /* Ignorer les espaces, tabulations et sauts de ligne */ }
.           { printf("Indésirable: '%s' (taille: %d)\n", yytext, yyleng); }
%%

int yywrap() { return 1; }

int main() {
    printf("Entrez du texte (Ctrl+D pour finir):\n");
    yylex();
    return 0;
}