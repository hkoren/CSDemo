#include <stdio.h>
#include <string.h>
#include <stdlib.h>

#define MAX_NAME_LENGTH 50
#define MAX_THINGS 10

// Thing structure (replaces C++ class)
typedef struct {
    char name[MAX_NAME_LENGTH];
    int value;
} Thing;

// Function to initialize a Thing (replaces C++ constructor)
void initThing(Thing* thing, const char* name, int value) {
    strncpy(thing->name, name, MAX_NAME_LENGTH - 1);
    thing->name[MAX_NAME_LENGTH - 1] = '\0'; // Ensure null termination
    thing->value = value;
}

// doSomething function (replaces C++ method)
int doSomething(Thing* thing) {
    printf("Thing '%s' is doing something with value: %d\n", thing->name, thing->value);
    // You can add more complex logic here
    return thing->value * 2;
}

// Helper function to calculate sum of array
int calculateSum(int* array, int size) {
    int total = 0;
    for (int i = 0; i < size; i++) {
        total += array[i];
    }
    return total;
}

int main() {
    // Create a small array of Thing objects
    Thing things[3];
    int numThings = 3;
    
    // Initialize the things
    initThing(&things[0], "Alpha", 10);
    initThing(&things[1], "Beta", 25);
    initThing(&things[2], "Gamma", 42);
    
    printf("=== Simple Demo: Processing Thing Objects ===\n");
    printf("Created %d thing objects\n", numThings);
    printf("\n");
    
    // Loop through the objects and invoke doSomething() with each object
    int results[3];
    for (int i = 0; i < numThings; i++) {
        results[i] = doSomething(&things[i]);
    }
    
    printf("\n");
    printf("=== Summary ===\n");
    printf("Processed %d objects\n", numThings);
    
    // Print results
    printf("Results: [");
    for (int i = 0; i < numThings; i++) {
        printf("%d", results[i]);
        if (i < numThings - 1) {
            printf(", ");
        }
    }
    printf("]\n");
    
    // Calculate and print sum
    int total = calculateSum(results, numThings);
    printf("Total sum of results: %d\n", total);
    
    return 0;
}