#include <iostream>
#include <vector>
#include <string>
#include <numeric>

class Thing {
private:
    std::string name;
    int value;

public:
    // Constructor
    Thing(const std::string& name, int value) : name(name), value(value) {}
    
    // doSomething method
    int doSomething() {
        std::cout << "Thing '" << name << "' is doing something with value: " << value << std::endl;
        // You can add more complex logic here
        return value * 2;
    }
    
    // Getter methods (optional, for accessing private members if needed)
    const std::string& getName() const { return name; }
    int getValue() const { return value; }
};

int main() {
    // Create a small array (vector) of Thing objects
    std::vector<Thing> things = {
        Thing("Alpha", 10),
        Thing("Beta", 25),
        Thing("Gamma", 42)
    };
    
    std::cout << "=== Simple Demo: Processing Thing Objects ===" << std::endl;
    std::cout << "Created " << things.size() << " thing objects" << std::endl;
    std::cout << std::endl;
    
    // Loop through the objects and invoke doSomething() with each object
    std::vector<int> results;
    for (Thing& thing : things) {
        int result = thing.doSomething();
        results.push_back(result);
    }
    
    std::cout << std::endl;
    std::cout << "=== Summary ===" << std::endl;
    std::cout << "Processed " << things.size() << " objects" << std::endl;
    
    // Print results
    std::cout << "Results: [";
    for (size_t i = 0; i < results.size(); ++i) {
        std::cout << results[i];
        if (i < results.size() - 1) {
            std::cout << ", ";
        }
    }
    std::cout << "]" << std::endl;
    
    // Calculate and print sum
    int total = std::accumulate(results.begin(), results.end(), 0);
    std::cout << "Total sum of results: " << total << std::endl;
    
    return 0;
}