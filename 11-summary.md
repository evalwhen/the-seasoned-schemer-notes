[cite_start]Based on the provided text, the first chapter of the book is Chapter 11, titled "Welcome Back to the Show"[cite: 10, 118]. [cite_start]It continues the numbering from its predecessor, *The Little Schemer*[cite: 45].

The chapter serves as a review and introduces a fundamental concept for building more complex recursive functions. Here's a breakdown of its content:

* [cite_start]**Review and Introduction:** The chapter begins by re-acquainting the reader with the `member?` function, which checks if an atom is present in a list [cite: 142, 143-148]. [cite_start]It then introduces a new problem: creating a function `two-in-a-row?` to determine if any atom appears twice consecutively in a list[cite: 166, 170].

* **Passing State with Arguments:** While developing `two-in-a-row?`, the chapter demonstrates that a simple recursive function isn't sufficient. [cite_start]A helper function is created that takes an additional argument to keep track of the preceding atom in the list[cite: 13].

* [cite_start]**The Eleventh Commandment:** This technique of using extra arguments to carry information through a recursion is formalized as "The Eleventh Commandment": **Use additional arguments when a function needs to know what other arguments to the function have been like so far**[cite: 17, 433].

* **Reinforcing the Concept:** The chapter reinforces this commandment with two more examples:
    * `sum-of-prefixes`: A function that calculates a new list where each element is the sum of the prefixes of the original list. [cite_start]This is achieved with a helper function that uses an extra argument to track the sum of the numbers seen so far[cite: 15, 16, 17].
    * `scramble`: A more complex function that requires knowing the entire prefix of the list at each step of the recursion. [cite_start]This is solved by passing a reversed version of the prefix as an additional argument[cite: 18, 19, 20].

In summary, Chapter 1 introduces the core technique of adding arguments to recursive functions to maintain state or history, a pattern that is essential for the more advanced topics covered later in the book.

