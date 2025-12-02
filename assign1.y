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

%token ENTIER VAR PLUS MINUS MULT DIV EXPON SEMICOLON LPAR RPAR LB RB ASSIGN

%type<nval> S E A M P F ENTIER
%type<sval> VAR


%%

Source: S ;

S : 
  
  | D S
  ;

D :
  VAR ASSIGN E SEMICOLON { set_value($1,$3); }
  | E SEMICOLON

E :
  E LB E RB 
    { $$ = $1 % $3; }
  | A
  ;

A :
  A PLUS M
    { $$ = $1 + $3; }
  | A MINUS M 
    { $$ = $1 - $3; }
  | M 
  ;

M : 
  M MULT P 
    { $$ = $1 * $3; }  
  | M DIV P 
    { $$ = $1 / $3; }
  | P 
  ;

P : 
  F
  | F EXPON P 
    { long val = $1; 
      long exp = $3;
      long result = 1;
      for(long i = 0; i<exp; i++) result *= val;
      $$ = result;}
  ;

F : 
  ENTIER
    { $$ = $1; }
  | VAR
    { $$ = get_value($1); }
  | LPAR E RPAR
    { $$ = $2; }
  ;

%%

int yyerror(char *s) {
    fprintf(stderr, "Erreur: %s\n", s);
    fprintf(stdout, "!!! ERREUR !!!\n");
    return 0;
}

int main(void) {
    yyparse();
    print_symbols();
    return 0;
}