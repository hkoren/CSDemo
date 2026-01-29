class Thing:
    def __init__(self, name, value):
        self.name = name
        self.value = value
    
    def doSomething(self):
        """Perform some action with this thing"""
        print(f"Thing '{self.name}' is doing something with value: {self.value}")
        # You can add more complex logic here
        return self.value * 2

def main():
    # Create a small array of Thing objects
    things = [
        Thing("Alpha", 10),
        Thing("Beta", 25),
        Thing("Gamma", 42)
    ]
    
    print("=== Simple Demo: Processing Thing Objects ===")
    print(f"Created {len(things)} thing objects")
    print()
    
    # Loop through the objects and invoke doSomething() with each object
    results = []
    for thing in things:
        result = thing.doSomething()
        results.append(result)
    
    print()
    print("=== Summary ===")
    print(f"Processed {len(things)} objects")
    print(f"Results: {results}")

if __name__ == "__main__":
    main()
