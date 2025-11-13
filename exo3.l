%{
#include <stdio.h>
%}

LANG_L      "%."[abc%]+".%"
PASSWORD    [a-zA-Z0-9]{8}
ID          [a-zA-Z][a-zA-Z0-9]*

%%
{LANG_L}    { printf("Langage L: %s\n", yytext); }
{PASSWORD}  { printf("Mot de passe: %s\n", yytext); }
{ID}        { printf("Identificateur: %s\n", yytext); }
[ \t\n]+    { /* Ignorer */ }
.           { printf("Non reconnu: %s\n", yytext); }
%%

int yywrap() { return 1; }

int main() {
    printf("Entrez du texte (Ctrl+D pour finir):\n");
    yylex();
    return 0;
}