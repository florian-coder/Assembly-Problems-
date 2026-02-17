# Susai FLorian - 312CA
## Assignment 2 - PCLP 2

### Task 1
For this task we need to determine whether the ant has permission to reserve certain rooms in the anthill, and this is done through the `check_permission` function. There are 24 rooms (bits) available, and by iterating we verify whether the ant is allowed to enter a room. These rooms can be found in the `ant_permissions` vector, indexed by the ant's ID. The traversal relies on multiple shifts so that the least significant bit corresponds to the room being checked and determines whether the request is valid.

### Task 3
This task involves encrypting and decrypting data using two functions named `treyfer_crypt` and `treyfer_dcrypt`.
 
The encryption function uses the Treyfer algorithm, which processes the data block with the help of a secret key and an S-box table. A variable is initialized with the first byte of the block, then for each byte the corresponding byte from the secret key is added, the S-box is applied, the next byte is added, a left rotation is executed, and the block is updated. This process is repeated for the number of rounds defined in `num_rounds`.

The decryption function reverses these operations to recover the original text. It iterates through the block in reverse, applying inverse transformations, including adding the key byte, applying the inverse of the S-box, rotating right, and subtracting the result from the next byte to restore the original block. This cycle ensures correct decryption of the encrypted data.

### Task 4

For this task we need to find the path in a matrix. The path in this matrix is formed by elements with the value `0`, while a wall is marked with `1`. The matrix is traversed by checking the coordinates to see where there is a `0`—whether above, below, left, or right. The traversal uses a loop that continues until the stack is empty. At the end the coordinates are saved, and the function finishes by restoring the stack and registers.
