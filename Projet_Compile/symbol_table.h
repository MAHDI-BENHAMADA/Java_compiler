#ifndef SYMBOL_TABLE_H
#define SYMBOL_TABLE_H

#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define HASH_SIZE 100

// Structure pour représenter un symbole
typedef struct Symbol {
    char *name;          // Nom du symbole (identificateur)
    char *type;          // Type du symbole (int, float, etc.)
    int scope;           // Portée du symbole (local, global, etc.)
    struct Symbol *next; // Pour gérer les collisions dans la table de hachage
} Symbol;

// Déclaration des fonctions
unsigned int hash(char *name);
void addSymbol(char *name, char *type, int scope);
Symbol *findSymbol(char *name);
void removeSymbol(char *name);
void printSymbolTable();

#endif // SYMBOL_TABLE_H