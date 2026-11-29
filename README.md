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
<br> Block Diagram<br>
goes here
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
<br> Block Diagram<br>
goes here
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
<br> Block Diagram<br>
goes here
- [Project Folder](/Lab3/project/)
- [Top Module](/Lab3/sources/simple_calc_first_sseg.v)
- [Dependency Modules](/Lab3/sources/Dependencies/)
- [Constraint](/Lab3/constraints/Nexys-A7-100T-Master.xdc)
<!-- -->
Lab 4: Accumulator<br>
Uses a register file to store the results of a calculator in memory. Which can be addressed and accessed using the load input<br>
<br> Block Diagram<br>
goes here
- [Project Folder](/Lab4/project/)
- [Top Module](/Lab4/sources/accumulator.v)
- [Dependency Modules](Lab4/sources/Dependencies/)
- [Constraint](/Lab4/constraints/Nexys-A7-100T-Master.xdc)
<!-- -->
Lab 5: UpDownLoad Counter<br>
Updated Display Driver uses time multiplexed signals to display multiple numbers at once, implemented as an UDL counter that can increment, decrement, or load a number from the inputs.<br>
<br> Block Diagram<br>
goes here
- [Project Folder](/Lab5/project/)
- [Display Driver Module](/Lab5/sources/sseg_driver_m.v)
- [UDL Counter Module](/Lab5/sources/counter_application.v)
- [Dependency Modules](/Lab5/sources/Dependencies/)
- [Constraint](/Lab5/constraints/ssegDriverClocked.xdc)
<!-- -->
Lab 6: Stopwatch<br>
Uses up counters and time multiplexed display driver to implement a stopwatch, with set/reset using pushbuttons.<br>
<br> Block Diagram<br>
goes here
- [Project Folder](/Lab6/project/)
- [Stopwatch Top Module](/Lab6/sources/Stopwatch.v)
- [Dependency Modules](Lab6/sources/Dependencies/)
- [Constraint](/Lab6/constraints/Nexys-A7-100T-Master.xdc)
- [Test Bench](/Lab6/simulations/stopwatch_sim.v)
<br><br>Stopwatch Simulation<br>
![stopwatch sim](Lab6/photos/stopwatchSIM.png)
<!-- -->

