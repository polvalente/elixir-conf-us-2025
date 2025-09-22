# **"Thinking in Functions: How Functional Programming Reshapes System Design"**
*45 minutes + Q&A*

## **Abstract**
E se a maneira como pensamos sobre dados, estado e comportamento pudesse mudar fundamentalmente como construímos sistemas de software? Esta palestra explora como os princípios da programação funcional—funções puras, imutabilidade e funções de ordem superior—oferecem uma abordagem radicalmente diferente para o design de sistemas em comparação com padrões tradicionais orientados a objetos. Usando Elixir como nossa lente, vamos contrastar como o pensamento funcional transforma tudo, desde fluxo de dados e gerenciamento de estado até concorrência e tratamento de erros, mostrando como problemas que requerem coordenação cuidadosa em OOP se tornam elegantemente simples ao abraçar princípios funcionais.

---

## **Opening Hook (2 minutes)**
- **Problem Statement**: "Why do some problems feel natural in one language but awkward in another?"
- **Preview**: Three core principles that change how we think about system design
- **Promise**: By the end, you'll see familiar problems through a completely different lens

---

## **Part 1: Data Immutability (10 minutes)**

### **What It Is (2 minutes)**
- **Definition**: Data that cannot be changed after creation
- **Quick Example**:
  ```elixir
  # Elixir
  list = [1, 2, 3]
  new_list = [0 | list]  # Creates new list, original unchanged
  ```
  vs
  ```java
  // Java
  List<Integer> list = new ArrayList<>();
  list.add(1);  # Mutates existing list
  ```

### **How It Changes Design (6 minutes)**
- **State Management Revolution**:
  - OOP: Objects hold and modify internal state
  - FP: Data flows through transformation chains
  - Show: Shopping cart as mutable object vs immutable state transitions

- **Concurrency Implications**:
  - OOP: Locks, synchronized blocks, defensive copying
  - FP: Share data fearlessly across processes
  - Show: Bank account updates with locks vs message passing

- **Debugging & Reasoning**:
  - OOP: "Who changed this and when?"
  - FP: Traceable data lineage
  - Show: Bug hunting in mutable vs immutable systems

### **When Mutability Makes Sense (2 minutes)**
- High-frequency calculations (game physics, graphics)
- Memory-constrained environments
- Interfacing with mutable systems

---

## **Part 2: Pure Functions (10 minutes)**

### **What They Are (2 minutes)**
- **Definition**: Same input → same output, no side effects
- **Quick Example**:
  ```elixir
  # Pure
  def calculate_tax(amount, rate), do: amount * rate

  # Impure
  def calculate_tax(amount) do
    rate = fetch_tax_rate_from_db()  # Side effect!
    amount * rate
  end
  ```

### **How They Change Design (6 minutes)**
- **Testing Revolution**:
  - OOP: Complex setup, mocking, state management
  - FP: Simple input/output verification
  - Show: Testing a user registration system

- **Modularity & Coupling**:
  - OOP: Objects share state, hidden dependencies
  - FP: Explicit inputs, predictable outputs
  - Show: Email service dependencies

- **Code Organization Philosophy**:
  - OOP: "What does this object do?"
  - FP: "How does data flow through transformations?"
  - Show: User profile updates as method vs pipeline

### **When Side Effects Are Necessary (2 minutes)**
- I/O operations (databases, APIs, files)
- User interfaces and interactions
- Logging and monitoring
- System integration points

---

## **Part 3: Higher-Order Functions (10 minutes)**

### **What They Are (2 minutes)**
- **Definition**: Functions that take or return other functions
- **Quick Example**:
  ```elixir
  # Function as parameter
  Enum.map([1, 2, 3], fn x -> x * 2 end)

  # Function returns function
  def multiplier(factor), do: fn x -> x * factor end
  ```

### **How They Change Design (6 minutes)**
- **Polymorphism Redefined**:
  - OOP: Method overriding, interface implementations
  - FP: Pass behavior as data
  - Show: Payment processing strategies

- **Code Reuse Revolution**:
  - OOP: Inheritance hierarchies, abstract classes
  - FP: Function composition, behavior combinations
  - Show: Data validation pipelines

- **Data Processing Philosophy**:
  - OOP: Iterator patterns, visitor patterns
  - FP: Map/filter/reduce pipelines
  - Show: Processing user analytics data

### **When Objects Excel (2 minutes)**
- Rich stateful entities (game characters, UI components)
- Complex domain models with deep behavior
- Encapsulating complex protocols or state machines

---

## **Part 4: The Compound Effect (10 minutes)**

### **How Principles Reinforce Each Other (2 minutes)**
- **The Synergy**: Immutable data + pure functions + higher-order functions
- **Emergent Properties**: What becomes possible when you combine them

### **Case Study: ML/Data Science Paradigms (3 minutes)**
**NumPy/PyTorch (Imperative) vs Nx/Axon (Functional)**

#### **The Stateful Complexity (PyTorch)**:
```python
# PyTorch - Managing mutable state everywhere
model = MyModel()
optimizer = torch.optim.Adam(model.parameters(), lr=0.001)
scheduler = torch.optim.lr_scheduler.StepLR(optimizer, step_size=10)
scaler = torch.cuda.amp.GradScaler()

# Training loop with mutation at every step
for epoch in range(num_epochs):
    model.train()  # Changes model state
    for batch in dataloader:
        optimizer.zero_grad()        # Mutates optimizer state

        with torch.cuda.amp.autocast():
            outputs = model(batch)   # Model weights can change
            loss = criterion(outputs, targets)

        scaler.scale(loss).backward()  # Mutates gradients
        scaler.step(optimizer)         # Mutates model weights
        scaler.update()                # Mutates scaler state
        scheduler.step()               # Mutates learning rate
```

#### **The Functional Approach (Axon)**:
```elixir
# Axon - Pure functions and immutable data
model =
  Axon.input("input")
  |> Axon.dense(128, activation: :relu)
  |> Axon.dropout()
  |> Axon.dense(10, activation: :softmax)

# Optimizer configuration as immutable data
optimizer = Polaris.Optimizers.adam(learning_rate: 0.001)

# Training step as pure function
defp train_step(model, params, optimizer_state, batch) do
  {loss, gradients} = value_and_grad(model, params, batch)
  {updates, new_optimizer_state} = Polaris.Updates.apply(optimizer, gradients, optimizer_state)
  new_params = Polaris.Updates.apply_updates(params, updates)
  {new_params, new_optimizer_state, loss}
end

# Training loop with explicit state threading
{final_params, _final_opt_state} =
  Enum.reduce(batches, {initial_params, initial_opt_state}, fn batch, {params, opt_state} ->
    {new_params, new_opt_state, _loss} = train_step(model, params, opt_state, batch)
    {new_params, new_opt_state}
  end)
```

#### **Why This Matters**:
- **PyTorch**: Track 5+ mutable objects, hidden state changes, potential race conditions
- **Axon**: Explicit state threading, all transformations visible, naturally parallelizable
- **Key Insight**: Even in performance-critical ML, functional principles make state management explicit and predictable

### **Architectural Emergence (4 minutes)**
- **From Principles to Patterns**:
  - Actor Model: How immutability enables message passing
  - Pipeline Architecture: Pure functions as composable stages
  - Supervision Trees: "Let it crash" as error handling strategy

- **Real Architecture Comparison**:
  - Traditional: Layered architecture with shared mutable state
  - Functional: Data transformation pipelines with isolated processes

### **Elixir Case Study: Massive Concurrency (1 minute)**
- **The "Let It Crash" Philosophy**:
  - Why it works: Immutable data + isolated processes
  - Contrast with defensive programming in mutable systems
- **Concurrency by Default**:
  - Million+ lightweight processes
  - No locks, no shared state, no race conditions
- **Real Numbers**: Show what this enables in practice

---

## **Closing (3 minutes)**
- **Key Insight**: Paradigms aren't just syntax—they're design philosophies
- **Takeaway**: Each approach optimizes for different kinds of complexity
- **Call to Action**: Try thinking functionally about your next design problem
- **Preview Q&A**: "What would this look like in your current project?"

---

## **Backup Slides/Content** (if time allows or for Q&A)
- Common functional patterns and their OOP equivalents
- Performance considerations and when to optimize
- Gradual adoption strategies in existing codebases
- Functional programming in other languages (F#, Clojure, Haskell)