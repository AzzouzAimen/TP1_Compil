%{
#include <stdio.h>
int maj_count = 0;
%}

%%
[A-Z]   { printf("Majuscule: %s\n", yytext); maj_count++; }
[a-z]   { printf("Minuscule: %s\n", yytext); }
.       { /* Ignorer tout autre caractère */ }
\n      { /* Ignorer les sauts de ligne */ }
%%

int yywrap() {
    printf("\nTotal de majuscules: %d\n", maj_count);
    return 1;
}

int main() {
    printf("Entrez du texte (Ctrl+D pour finir):\n");
    yylex();
    return 0;
}