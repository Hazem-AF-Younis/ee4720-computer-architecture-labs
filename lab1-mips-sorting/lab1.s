#This code is for lab1 which sums the first N (odd) elements of a constant array 

.data #constants and variables go in this block 

arrSorted:.space 48#sorted array 

 

N:.word 0 #loop counter 

sumOfOdds:.word 0 

printPrompt:    .asciiz "Enter the number of the first N odd elements to be summed up: " 

space:.asciiz"  " 

printSortArry:.asciiz"\nSorted Array:\n" 

printP1:.asciiz"\n\nSum of the first " 

printP2:.asciiz" odd numbers: " 

arrUnsorted:.word 12, 7, 9, 2, 8, 1, 5, 3, 11, 4, 10, 6 #constant array of numbers (given), unsorted 

 

sum:.word 0 #location of the final sum 

  

.text #Assembly instructions start here 

 

.globl main #define 'main' globally 

 

main: 

la $a0, printPrompt#loads address of user prompt 

li$v0,4#load for system call to print 

syscall 

li$v0,5#load for system call to read input 

syscall 

move $s0, $v0#moves user input to $s0 

la $a0,arrUnsorted#loads the unsorted array 

la $s1, arrSorted#loads address of to be sorted array 

move $a1,$s1#moves to be sorted array  

addi $s2, $zero, 12#s2 = loop count = 12 

move $a2,$s2#moves loop count 

jal BubbleSort#jumps to BubbleSort, linking the return address 

la $a0,printSortArry#loads address of text to be printed 

li $v0,4#load for system call to print 

syscall 

move $t0,$zero#reset index to 0 

printArray:bge$t0,$s2,exit#compare index to array count 

sll $t1,$t0,2#shift index left x2 (multiply by 4) 

add$t2,$t1,$s1#adds base address of array with index  

lw$a0,0($t2)#loads s[i] to a0 

li$v0,1#load for system call to print integer 

syscall 

la$a0,space#loads address of string "   " 

li$v0,4#load for system call to print string 

syscall 

addi $t0,$t0,1#adds 1 to index 

j printArray#jumps to printArray: 

exit: move $a0,$s1#move address of sorted array 

move $a1,$s0#move N to argument register 

jal sumOdds#jumps to sumOdds, linking the return address 

move $s3,$v0#copies sum into s3 

la$t0,sumOfOdds#load address of sum 

sw$s3,0($t0)#stores sum into s3 

la$a0,printP1#loads address of printP1 to argument register 

li$v0,4#loads for system call to print string 

syscall 

move$a0,$s0#moves N to argument register 

li$v0,1#loads for system call to print integer 

syscall 

la $a0,printP2#loads address of printP2 to a0 

li$v0,4#loads for system call to print string 

syscall 

move$a0,$s3#moves sum of odds into a0 

li $v0,1#loads for system call to print integer 

syscall 

li  $v0,10#loads for system call to exit 

syscall 

.end#end main block 

BubbleSort:addi$sp, $sp, -20#start BubbleSort, allocate stack 

sw$s4, 16($sp)#preserve s4 

sw$s3, 12($sp)#preserve s3 

sw$s2, 8($sp)#preserve s2 

sw$s1, 4($sp)#preserve s1 

sw$s0, 0($sp)#preserve s0 

move$s2, $a0#Moves address of unsorted array 

move$s3, $a1#Moves address of sorted array 

move$s4, $a2#Moves array count 

move$s0, $zero#reset index to 0 

copyUn2Sort:sll$t0, $s0, 2#t0 = i *4 

add$t1, $s2, $t0#stores address of unsorted[i] 

add$t2, $s3, $t0#stores address of sorted[i] 

lw$t3, 0($t1)#load t3 with unsorted[i] 

sw$t3, 0($t2)#overwrite t3 with sorted[i] 

addi$s0, $s0, 1#increment i 

blt$s0, $s4, copyUn2Sort#compare i with array count  

move$s0, $zero#Reset i to 0 

forLoopOut:bge $s0, $s4, doneOut#compare i with array count >= and branch 

addi $s1, $s0, -1#new index, k = i - 1 

forLoopIn:blt $s1, $zero, doneIn#branch for k less than 0 

sll $t0, $s1, 2#t0 = k *4 

add $t1, $s3, $t0#store adress of sorted[k] 

lw $t2, 0($t1)#load sorted[k] 

lw $t3, 4($t1)#load sorted[k+1] 

ble $t2, $t3, doneIn#branch if sorted[k] <= sorted[k+1] 

sw $t3, 0($t1)#sorted[k] -> sorted[k+1] 

sw $t2, 4($t1)#sorted[k+1] -> sorted[k] 

addi $s1, $s1, -1#increment i 

j forLoopIn#jump to forLoopIn: 

doneIn:addi $s0, $s0, 1#increse index by 1 

j forLoopOut#jump to forLoopOut 

doneOut:lw$s4, 16($sp)#retrieve  s4 from stack  

lw$s3, 12($sp)#retrieve  s3 from stack  

lw$s2, 8($sp)#retrieve  s2 from stack  

lw$s1, 4($sp)#retrieve  s1 from stack  

lw$s0, 0($sp)#retrieve  s0 from stack  

addi $sp, $sp, 20#deallocate used stack  

jr $ra#return to caller address 

### Sum Odds ### Function to produce the sum of the first N odd integers in arrSorted. 

sumOdds:move $t0, $a0#load base address of unsorted array into t0 

move $t1, $a1#moves N into t1 

move $t2, $zero#initializing loop counter  

move $t3, $zero #initializing sum  

li $t5, 1#load 1 into t5 as odd number checker 

addi $t6, $zero, 12#define array size 

 

loop:sll $t4, $t2, 2#multiply loop counter by 4 

add $t4, $t0, $t4#load address of unsorted array item into t4 

lw $t4, 0($t4) 

and $t7, $t4, $t5#t7 = 1 if t4 is odd 

beq $t7, $zero, skip#will branch to skip if even 

add $t3, $t3, $t4#add odd number to sum 

addi $t1, $t1, -1#reduce N by 1 

beqz $t1, leave#branch if N = 0 

skip:addi $t2, $t2, 1#increment loop counter 

blt $t2, $t6, loop#branch if array size is less than loop counter 

leave:move $v0, $t3#pass sum back to the register caller 

jr $ra#return to caller address