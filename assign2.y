%{
#include <stdio.h>
#include "table_symboles.h"
int yyparse();
int yylex();
int yyerror(char *s);
%}

%union {
  long nval;
  char *sval;
}

// Cette ligne doit être modifiée pour donner à bison la bonne priorité/associativité des opérateurs.
%token <nval> ENTIER
%token <sval> VAR
%token PLUS MINUS MULT DIV EXPON SEMICOLON LB RB MODULO ASSIGN INTERO COLON LPAR RPAR

%left LB RB
%left PLUS MINUS
%left MULT DIV
%right EXPON


%left LPAR RPAR

%type <nval> S E M A




%%

// A FAIRE
Source: E                 { print_symbols(); }

E :
    
    | E M
    ;

M : 
    A SEMICOLON
    | S SEMICOLON
    ;

A :
    VAR ASSIGN A    { set_value($1, $3); $$ = $3; }
    | S             { $$ = $1; }
    ;

S :
    S LB S RB                      { $$ = $1 % $3; }
  | S PLUS S                       { $$ = $1 + $3; }
  | S MINUS S                      { $$ = $1 - $3; }
  | S MULT S                       { $$ = $1 * $3; }
  | S DIV S                        { $$ = $1 / $3; }
  | S EXPON S                      { long val = $1; 
                                     long exp = $3;
                                     long result = 1;
                                     for(long i = 0; i<exp; i++) result *= val;
                                     $$ = result;}
  | ENTIER              { $$ = $1; }
  | VAR                 { $$ = get_value($1); }
  | LPAR S RPAR         { $$ = $2; }
;
  

%%

int yyerror(char *s) {
    fprintf(stderr, "Erreur: %s\n", s);
    fprintf(stdout, "!!! ERREUR !!!\n");
    return 0;
}

int main(void) {
    yyparse();
    return 0;
}