%{
#include <stdio.h>
#include "symbol_table.h" // Inclure l'en-tête de la table de symboles
extern char *yytext;   
extern int yylex(void); // Déclarer yylex
int nb_ligne=1;
int col=1;
void yyerror( char *s) ;
%}

%start S

%token mc_public mc_private mc_protected mc_class mc_interface mc_extends mc_implements mc_new mc_this mc_String mc_args mc_try mc_catch mc_finally mc_throw mc_throws ClassName
%token mc_static mc_void mc_final mc_import mc_package mc_return mc_main mc_int mc_float mc_double mc_char mc_boolean idf val_INTEGER val_REAL val_CHAR val_BOOL Comnt Comnts
%token mc_if mc_else mc_switch mc_case mc_default mc_break mc_for mc_while mc_do mc_and mc_not mc_or mc_print dbadd dbsub
%token divi add mul mod sub cg cd cfg cfd prg prd crg crd accg accd aff naff daff dpn vrg poin ftr pvg
%token STRING
%%
S: mc_public mc_class ClassName accg Main accd {printf("syntaxe correcte"); YYACCEPT;}
;
Main: mc_public mc_static mc_void mc_main prg mc_String crg crd mc_args prd accg Code accd
    {
        printf("Méthode main reconnue avec les paramètres String[] args\n");
    }
;
Code: Code Declaration 
    | Code Operation 
    | Code Control
    | Code Switch
    | Code Print
    | Code Boucle
    | Declaration
    | Operation
    | Control
    | Switch
    | Print
    | Boucle
;
Declaration: mc_int idf pvg
        |   mc_int idf aff val_INTEGER pvg
        |   mc_float idf pvg 
        |   mc_float idf aff val_INTEGER pvg  // Accepter une valeur entière pour un float
        |   mc_float idf aff val_REAL pvg 
        |   mc_char idf pvg 
        |   mc_char idf aff val_CHAR pvg 
        |   mc_boolean idf pvg
        |   mc_boolean idf aff val_BOOL pvg
;
;
Operation:  idf aff Var op Var pvg
        |   idf aff Var pvg  
        |   dbOpe pvg 
;
op: add | sub | mod | divi | mul
;
Var:  Variable
    | idf
    | prg Var op Var prd
;
Variable: val_INTEGER | val_REAL | val_CHAR | val_BOOL
;
Control: mc_if prg Cond prd accg Code accd
    |    mc_if prg Cond prd accg Code accd mc_else accg Code accd
;
Cond: idf Comp Var
    | Cond Logique idf Comp Var
;
Comp: cg | cd | cfg | cfd | daff | naff 
;
Logique: mc_and | mc_not | mc_or
;
Switch: mc_switch prg idf prd accg listCases defaultCase accd
;
listCases: mc_case Variable dpn Code mc_break pvg 
        | listCases mc_case Variable dpn Code mc_break pvg
;
defaultCase: mc_default dpn Code 
;
TextChar: val_CHAR 
        | TextChar val_CHAR
;
PrintText: ftr TextChar ftr 
    {
        printf("Chaîne de caractères reconnue : %s\n", $2);
    }
    |  idf
    |  PrintText vrg ftr TextChar ftr
    |  PrintText vrg idf
;
Print: mc_print prg STRING prd pvg
    {
        printf("Instruction print reconnue avec la chaîne : %s\n", $3);
    }
;
Boucle: mc_for CondIf accg Code accd
    |   mc_while prg Cond prd accg Code accd  
    |   mc_do accg Code accd mc_while prg Cond prd pvg
;
CondIf: prg mc_int idf aff val_INTEGER pvg Cond pvg dbOpe prd
;
dbOpe: idf dbadd 
    |  idf dbsub
;
%% 

int main() {
    yyparse();
    return 0; // Retourner 0 pour indiquer une exécution réussie
}


int yywrap() {
    return 1; // Retourner 1 pour indiquer la fin de l'entrée
}

void yyerror(char *s) {
    printf("Erreur Syntaxique a la ligne %d, colonne %d, entite : %s\n", nb_ligne, col, yytext);
}