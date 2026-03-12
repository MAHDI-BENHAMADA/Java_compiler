#include "symbol_table.h"

// Table de hachage pour stocker les symboles
Symbol *hashTable[HASH_SIZE] = {NULL};

// Fonction de hachage pour mapper un nom à un index dans la table de hachage
unsigned int hash(char *name) {
    unsigned int hashValue = 0;
    for (int i = 0; name[i] != '\0'; i++) {
        hashValue = hashValue * 31 + name[i];
    }
    return hashValue % HASH_SIZE;
}

// Ajouter un symbole à la table de hachage
void addSymbol(char *name, char *type, int scope) {
    unsigned int index = hash(name);
    Symbol *newSymbol = (Symbol *)malloc(sizeof(Symbol));
    newSymbol->name = strdup(name);
    newSymbol->type = strdup(type);
    newSymbol->scope = scope;
    newSymbol->next = hashTable[index];
    hashTable[index] = newSymbol;
}

// Rechercher un symbole dans la table de hachage
Symbol *findSymbol(char *name) {
    unsigned int index = hash(name);
    Symbol *current = hashTable[index];
    while (current != NULL) {
        if (strcmp(current->name, name) == 0) {
            return current;
        }
        current = current->next;
    }
    return NULL; // Symbole non trouvé
}

// Supprimer un symbole de la table de hachage
void removeSymbol(char *name) {
    unsigned int index = hash(name);
    Symbol *current = hashTable[index];
    Symbol *previous = NULL;
    while (current != NULL) {
        if (strcmp(current->name, name) == 0) {
            if (previous == NULL) {
                hashTable[index] = current->next;
            } else {
                previous->next = current->next;
            }
            free(current->name);
            free(current->type);
            free(current);
            return;
        }
        previous = current;
        current = current->next;
    }
}

// Afficher la table de symboles (pour le débogage)
void printSymbolTable() {
    printf("Symbol Table:\n");
    for (int i = 0; i < HASH_SIZE; i++) {
        Symbol *current = hashTable[i];
        while (current != NULL) {
            printf("Name: %s, Type: %s, Scope: %d\n", current->name, current->type, current->scope);
            current = current->next;
        }
    }
}