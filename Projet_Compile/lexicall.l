%{
#include "parser.tab.h"
extern int nb_ligne;
extern int col;

%}

lettreM [A-Z]
lettre [a-zA-Z]
chiffre [0-9]
val_INTEGER {chiffre}+
val_REAL ({val_INTEGER}"."{val_INTEGER})
val_CHAR "'"({lettre}|{chiffre})"'" 
val_BOOL "true"|"false"
ClassName {lettreM}({lettre}|{chiffre})*
IDF {lettre}({lettre}|{chiffre})*

%%

"public"     {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_public;}
"private"    {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_private;}
"protected"  {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_protected;}

"class"      {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_class;}
"interface"  {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_interface;}
"extends"    {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_extends;}
"implements" {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_implements;}
"new"        {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_new;}
"this"       {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_this;}

"String"     {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_String;}
"args"       {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_args;}

"try"        {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_try;}
"catch"      {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_catch;}
"finally"    {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_finally;}
"throw"      {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_throw;}
"throws"     {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_throws;}

"static"     {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_static;}
"void"       {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_void;}
"final"      {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_final;}
"import"     {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_import;}
"package"    {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_package;}
"return"     {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_return;}
"main"       {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_main;}

"int"        {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_int;}
"float"      {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_float;}
"double"     {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_double;}
"char"       {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_char;}
"boolean"    {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_boolean;}

"if"         {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_if;}
"else"       {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_else;}
"switch"     {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_switch;}
"case"       {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_case;}
"default"    {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_default;}
"break"      {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_break;}
"for"        {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_for;}
"while"      {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_while;}
"do"         {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_do;}

"System.out.print"    {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_print;}

"&&"         {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_and;}
"!"          {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_not;}
"||"         {col = col + yyleng; printf("%s reconnu\n", yytext); return mc_or;}

{val_INTEGER}   {col=col+yyleng; printf("%s reconnu\n",yytext);   return val_INTEGER;}
{val_CHAR}      {col=col+yyleng; printf("%s reconnu\n",yytext);   return val_CHAR;}
{val_BOOL}      {col=col+yyleng; printf("%s reconnu\n",yytext);   return val_BOOL;}
{ClassName}     {col=col+yyleng; printf("%s reconnu\n",yytext);   return ClassName;}
{IDF}           {col=col+yyleng; printf("%s reconnu\n",yytext);   return idf;}
{val_REAL}      {col=col+yyleng; printf("%s reconnu\n",yytext);   return val_REAL;}

"/"          {col = col + yyleng; printf("%s reconnu\n", yytext); return divi;}
"+"          {col = col + yyleng; printf("%s reconnu\n", yytext); return add;}
"++"         {col = col + yyleng; printf("%s reconnu\n", yytext); return dbadd;}
"*"          {col = col + yyleng; printf("%s reconnu\n", yytext); return mul;}
"-"          {col = col + yyleng; printf("%s reconnu\n", yytext); return sub;}
"--"         {col = col + yyleng; printf("%s reconnu\n", yytext); return dbsub;}
"%"          {col = col + yyleng; printf("%s reconnu\n", yytext); return mod;}
">"          {col = col + yyleng; printf("%s reconnu\n", yytext); return cg;}
"<"          {col = col + yyleng; printf("%s reconnu\n", yytext); return cd;}
">="         {col = col + yyleng; printf("%s reconnu\n", yytext); return cfg;}
"<="         {col = col + yyleng; printf("%s reconnu\n", yytext); return cfd;}
"("          {col = col + yyleng; printf("%s reconnu\n", yytext); return prg;}
")"          {col = col + yyleng; printf("%s reconnu\n", yytext); return prd;}
"["          {col = col + yyleng; printf("%s reconnu\n", yytext); return crg;}
"]"          {col = col + yyleng; printf("%s reconnu\n", yytext); return crd;}
"{"          {col = col + yyleng; printf("%s reconnu\n", yytext); return accg;}
"}"          {col = col + yyleng; printf("%s reconnu\n", yytext); return accd;}
"="          {col = col + yyleng; printf("%s reconnu\n", yytext); return aff;}
"!="         {col = col + yyleng; printf("%s reconnu\n", yytext); return naff;}
"=="         {col = col + yyleng; printf("%s reconnu\n", yytext); return daff;}
":"          {col = col + yyleng; printf("%s reconnu\n", yytext); return dpn;}
","          {col = col + yyleng; printf("%s reconnu\n", yytext); return vrg;}
"."          {col = col + yyleng; printf("%s reconnu\n", yytext); return poin;}
"'"          {col = col + yyleng; printf("%s reconnu\n", yytext); return ftr;}
";"          { return pvg; }
\"([^\"\\]|\\.)*\"   {col = col + yyleng; printf("Chaîne de caractères reconnue : %s\n", yytext); return STRING;}

[ \t]
\n {nb_ligne++; }

. {printf("erreur lexical a la ligne %d  la col %d entite %s\n", nb_ligne, col, yytext);}
%%