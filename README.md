# 3300L_Myers
Verilog Design Projects Fall2026. Implemented on Nexys A7-100t.<br>
<br>Lab 0: Multiplexer  
Created a 3 bit 4 to 1 multiplexer by instantiating a multiplexer module.<br>
- [Project Folder](/Lab0/Mux_Behavioral/)
- [Top Module](/Lab0/Mux_B.v)
- [Constraint](/Lab0/Nexys-A7-100T-Master.xdc)
<!-- -->
Lab 1: Multiplier and Calculator<br>
4-bit carry-save array multiplier out of full adders. Combined into a multiplexed calculator that can either add or multiply 2 4 bit numbers for an 8 bit result.<br>
- [Project Folder](/Lab1/project/)
- [Top Module](/Lab1/sources/Top.v)
- [Dependency Modules](/Lab1/sources/Dependencies/)
- [Constraint](/Lab1/constraints/Nexys-A7-100T-Master.xdc)
- [Test Bench](/Lab1/simulations/csa_multiplierSIM.v)
<br><br>Sim Output<br>   
![mult sim](/Lab1/photos/sim.png)
<!-- -->
Lab 2: Binary to BCD<br>
Converts Binary to Binary Coded Decimal using double dabble/shift add 3 method. Tested by implementing previous calculator<br>
<br>Diagram<br>
![Lab2 diagram](/Lab2/photos/Conversion_Diagram.png)
- [Project Folder](/Lab2/project/)
- [Top Module](/Lab2/sources/TOP.v)
- [Dependency Modules](/Lab2/sources/dependencies/)
- [Constraint](/Lab2/constraints/Nexys-A7-100T-Master.xdc)
- [Test Benches](/Lab2/simulations/)
<br><br>Double Dabble Sim Output<br>
![DDSO](</Lab2/photos/BIN2BCD.png>)
<!-- -->
Lab 3: Rudimentary 7-Segment Display Driver<br>
Uses combinational logic to display BCD numbers onto the 7-Segment Displays on the board. Wired to output of simple calculator to display the result of simple calculations<br>
- [Project Folder](/Lab3/project/)
- [Top Module](/Lab3/sources/simple_calc_first_sseg.v)
- [Dependency Modules](/Lab3/sources/Dependencies/)
- [Constraint](/Lab3/constraints/Nexys-A7-100T-Master.xdc)
<!-- -->
Lab 4: Accumulator<br>
Uses a register file to store the results of a calculator in memory. Which can be addressed and accessed using the load input<br>
<br> Block Diagram<br>
<br> Block Diagram<br>
![lab4 bd](/Lab4/photos/Block_Diagram.png)
- [Project Folder](/Lab4/project/)
- [Top Module](/Lab4/sources/accumulator.v)
- [Dependency Modules](Lab4/sources/Dependencies/)
- [Constraint](/Lab4/constraints/Nexys-A7-100T-Master.xdc)
<!-- -->
Lab 5: UpDownLoad Counter<br>
Updated Display Driver uses time multiplexed signals to display multiple numbers at once, implemented as an UDL counter that can increment, decrement, or load a number from the inputs.<br>
<br> Block Diagram<br>
![Lab5 bd](/Lab5/photos/Block_Diagram_Lab5.png)
- [Project Folder](/Lab5/project/)
- [Display Driver Module](/Lab5/sources/sseg_driver_m.v)
- [UDL Counter Module](/Lab5/sources/counter_application.v)
- [Dependency Modules](/Lab5/sources/Dependencies/)
- [Constraint](/Lab5/constraints/ssegDriverClocked.xdc)
<!-- -->
Lab 6: Stopwatch<br>
Uses up counters and time multiplexed display driver to implement a stopwatch, with set/reset using pushbuttons.<br>
- [Project Folder](/Lab6/project/)
- [Stopwatch Top Module](/Lab6/sources/Stopwatch.v)
- [Dependency Modules](Lab6/sources/Dependencies/)
- [Constraint](/Lab6/constraints/Nexys-A7-100T-Master.xdc)
- [Test Bench](/Lab6/simulations/stopwatch_sim.v)
<br><br>Stopwatch Simulation<br>
![stopwatch sim](Lab6/photos/stopwatchSIM.png)
<!-- -->
Lab 7: Finite State Machines<br>
No on board implementation. 3 FSM: Detect when a sequence appears at a serialized input, Detect whether the number of ones in an input is odd or even, and detect when the input has the same 3 inputs consecutively.<br>
<br> FSM State Diagram Part 3<br>
![lab7 fsm](/Lab7/photos/Block_Diagram_Lab7.PNG)
- [Project Folder](/Lab7/project/)
- [Part 1 FSM Module](/Lab7/sources/FSM_Top.v)
- [Part 2 FSM Module](/Lab7/sources/conseq_sequence.v)
- [Part 1 Test Bench](/Lab7/simulations/FSM_Sim.v)
<br><br>Part 1 Sim Results<br>
![p1sr](/Lab7/photos/FSM_sim.png)
- [Part 2 Test Bench](/Lab7/simulations/conseq_sequence_sim.v)
<br><br>Part 2 Sim Results<br>
![p2sr](/Lab7/photos/Sequence_sim.png)
<!-- -->
Lab 8: Parking Lot Occupancy<br>
Utilizes an FSM as well as an Up Down Counter to keep count of cars entering and exiting a carpark.<br>
<br>FSM State Diagram for Entrance<br>
![lab 8 enter fsm](/Lab8/photos/Block_Diagram_Lab8ENTERS.PNG)<br>
<br>FSM State Diagram for Exit<br>
![lab8 exit fsm](/Lab8/photos/Block_Diagram_Lab8EXITS.PNG)
- [Project Folder](/Lab8/project/)
- [Top Module](/Lab8/sources/car_counter.v)
- [Dependency Modules](/Lab8/sources/Dependencies/)
- [Constraint](/Lab8/constraints/Nexys-A7-100T-Master.xdc)
<!-- -->
Lab 9: Vending Machine<br>
Uses an FSM to take coin inputs(nickel, dime, quarter) until the total adds up to at least 25 cents, at which point the device locks, a light switches from red to green to signal a the item is available, and then sends a signal to show the amount of change due.<br>
<br>FSM State Diagram<br>
![lab9 fsm](/Lab9/photos/Block_Diagram_Lab9.PNG)
- [Project Folder](/Lab9/project/)
- [Top Module](/Lab9/sources/vending_machine.v)
- [Dependency Modules](/Lab9/sources/Dependencies/)
- [Constraint](Lab9/constraints/Nexys-A7-100T-Master.xdc)
<!-- -->
Lab 10: Morse Decoder<br>
Takes a morse code input through a button and converts to binary, 0 for dot, 1 for dash, and a positional counter that helps to differentiate between a 0(no information) and a 0(dot detected).<br>
<br>FSM State Diagram<br>
![lab10 fsm](/Lab10/photos/Block_Diagram_Lab10MORSE.PNG)<br>
<br>Block Diagram<br>
![lab10 bd](/Lab10/photos/Block_Diagram_Lab10.png)
- [Project Folder](/Lab10/project/)
- [Top Module](/Lab10/sources/morse_decoder.v)
- [Dependency Modules](/Lab10/sources/Dependencies/)
- [Constraint](/Lab10/constraints/Nexys-A7-100T-Master.xdc)
<!-- -->
Lab 11: Morse to ASCII<br>
Uses Lab 10 morse decoder along with FIFO module and BRAM to convert the detected morse sequence into a valid ASCII character.<br>
<br>Block Diagram<br>
![lab11 bd](/Lab11/photos/Block_Diagram_Lab11.png)
- [Project Folder](/Lab11/project/)
- [Top Module](/Lab11/sources/morse2ASCII.v)
- [Dependecy Modules](/Lab11/sources/Dependencies/)
- [Constraint](/Lab11/constraints/Nexys-A7-100T-Master.xdc)
<!-- -->
Lab 12: Morse to UART<br>
Building off of labs 10 and 11, connect the Morse decoder through the USB using UART. Sends ASCII characters to a terminal connected to your USB port.<br>
<br>Block Diagram<br>
![lab12 bd](/Lab12/photos/Block_Diagram_Lab12.png)
- [Project Folder](/Lab12/project/)
- [Top Module](/Lab12/sources/morse2ASCII.v)
- [Dependency Modules](/Lab12/sources/Dependencies)
- [Constraint](/Lab12/constraints/Nexys-A7-100T-Master.xdc)
- [Test Bench](/Lab12/simulations/morse2ASCII_tb.v)
<br><br>Test Bench Results<br>
![TB](/Lab12/photos/TB_Console_output.png)
