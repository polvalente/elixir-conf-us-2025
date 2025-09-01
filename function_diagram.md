# Mathematical Function Diagram

## Function: f(x) = (3 *x + 2* x) / 10

```mermaid
flowchart TD
    A[Input: x] --> B[Calculate 3*x]
    A --> C[Calculate 2*x]
    B --> D["Add results"]
    C --> D
    D --> E["Divide by 10"]
    E --> F[Output f(x)]
```
