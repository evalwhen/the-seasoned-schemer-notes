Of course. The next chapter is Chapter 14, titled "Let There Be Names." This chapter introduces the `let` construct as a way to name the results of expressions, which helps to avoid re-computing values and can make code easier to read.

Here is a summary of the key concepts from Chapter 14:

* **The Problem of Repeated Expressions**: The chapter highlights that in some functions, the same expression may be written and evaluated multiple times. [cite_start]This is inefficient and can make the code harder to understand[cite: 72]. [cite_start]The `depth*` function is used as an example where recursive calls like `(depth* (car l))` and `(depth* (cdr l))` are repeated[cite: 76].

* **Introducing `let` to Name Values**: To solve this, the chapter introduces `let`. [cite_start]This construct allows you to compute the value of an expression once, give that value a temporary name, and then use that name throughout the rest of the `let`'s body[cite: 72]. This prevents redundant calculations.

* [cite_start]**The Fifteenth Commandment**: This practice is formalized into **The Fifteenth Commandment**: "Use `(let ...)` to name the values of repeated expressions in a function definition if they may be evaluated twice for one and the same use of the function."[cite: 80, 352]. [cite_start]The chapter refactors functions like `depth*` and `remberl*` using `let` to show this principle in action[cite: 76, 73].

* [cite_start]**`let` for Sequential Actions**: The chapter also introduces a less common form of `let` where two expressions can be placed in the value part[cite: 84, 85]. In this case, the first expression is evaluated and its result is ignored, and then the second expression is evaluated to provide the value for the `let`. [cite_start]This is used in combination with `letcc` to first set up a continuation (an exit point) and then proceed with the main computation[cite: 84, 85].

In summary, Chapter 14 introduces `let` as a tool for local naming. Its primary use is to improve efficiency and readability by calculating a value once and reusing it, but it can also be used to structure sequential operations, especially when working with control structures like `letcc`.

