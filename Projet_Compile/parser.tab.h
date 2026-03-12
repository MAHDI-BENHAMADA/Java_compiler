
/* A Bison parser, made by GNU Bison 2.4.1.  */

/* Skeleton interface for Bison's Yacc-like parsers in C
   
      Copyright (C) 1984, 1989, 1990, 2000, 2001, 2002, 2003, 2004, 2005, 2006
   Free Software Foundation, Inc.
   
   This program is free software: you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation, either version 3 of the License, or
   (at your option) any later version.
   
   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.
   
   You should have received a copy of the GNU General Public License
   along with this program.  If not, see <http://www.gnu.org/licenses/>.  */

/* As a special exception, you may create a larger work that contains
   part or all of the Bison parser skeleton and distribute that work
   under terms of your choice, so long as that work isn't itself a
   parser generator using the skeleton or a modified version thereof
   as a parser skeleton.  Alternatively, if you modify or redistribute
   the parser skeleton itself, you may (at your option) remove this
   special exception, which will cause the skeleton and the resulting
   Bison output files to be licensed under the GNU General Public
   License without this special exception.
   
   This special exception was added by the Free Software Foundation in
   version 2.2 of Bison.  */


/* Tokens.  */
#ifndef YYTOKENTYPE
# define YYTOKENTYPE
   /* Put the tokens into the symbol table, so that GDB and other debuggers
      know about them.  */
   enum yytokentype {
     mc_public = 258,
     mc_private = 259,
     mc_protected = 260,
     mc_class = 261,
     mc_interface = 262,
     mc_extends = 263,
     mc_implements = 264,
     mc_new = 265,
     mc_this = 266,
     mc_String = 267,
     mc_args = 268,
     mc_try = 269,
     mc_catch = 270,
     mc_finally = 271,
     mc_throw = 272,
     mc_throws = 273,
     ClassName = 274,
     mc_static = 275,
     mc_void = 276,
     mc_final = 277,
     mc_import = 278,
     mc_package = 279,
     mc_return = 280,
     mc_main = 281,
     mc_int = 282,
     mc_float = 283,
     mc_double = 284,
     mc_char = 285,
     mc_boolean = 286,
     idf = 287,
     val_INTEGER = 288,
     val_REAL = 289,
     val_CHAR = 290,
     val_BOOL = 291,
     Comnt = 292,
     Comnts = 293,
     mc_if = 294,
     mc_else = 295,
     mc_switch = 296,
     mc_case = 297,
     mc_default = 298,
     mc_break = 299,
     mc_for = 300,
     mc_while = 301,
     mc_do = 302,
     mc_and = 303,
     mc_not = 304,
     mc_or = 305,
     mc_print = 306,
     dbadd = 307,
     dbsub = 308,
     divi = 309,
     add = 310,
     mul = 311,
     mod = 312,
     sub = 313,
     cg = 314,
     cd = 315,
     cfg = 316,
     cfd = 317,
     prg = 318,
     prd = 319,
     crg = 320,
     crd = 321,
     accg = 322,
     accd = 323,
     aff = 324,
     naff = 325,
     daff = 326,
     dpn = 327,
     vrg = 328,
     poin = 329,
     ftr = 330,
     pvg = 331,
     STRING = 332
   };
#endif



#if ! defined YYSTYPE && ! defined YYSTYPE_IS_DECLARED
typedef int YYSTYPE;
# define YYSTYPE_IS_TRIVIAL 1
# define yystype YYSTYPE /* obsolescent; will be withdrawn */
# define YYSTYPE_IS_DECLARED 1
#endif

extern YYSTYPE yylval;


