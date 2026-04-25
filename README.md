# PIPELINE-PROCESSOR-DESIGN

*COMPANY*: CODTECH IT SOLUTIONS

*NAME*: MYGAPULA DINESH KUMAR

*INTERN ID*:CTIS7586

*DURATION*:4 WEEKS

*MENTOR*:NEELA SANTOSH

(TASK SUMMARY):-
AIM:-
To design a 4-stage pipelined processor for instructions like ADD, SUB, and LOAD, we need to break the execution flow into distinct segments that can operate concurrently. In a pipeline, while one instruction is being executed, the next is being decoded, and the one after that is being fetched.
APPARATUS:-
Verilog/VHDL or digital design simulator such as Logisim, Vivado, ModelSim, or Quartus
Computer system for coding and simulation
Basic instruction set and test inputs
THEORY:-
A pipelined processor improves performance by dividing instruction execution into stages so multiple instructions can be processed at the same time.
In a 4-stage pipeline, the stages are usually:
IF – Instruction Fetch
Fetches the instruction from instruction memory.
ID – Instruction Decode
Decodes the instruction and reads required registers.
EX – Execute
Performs arithmetic/logic operation or calculates memory address.
WB – Write Back
Writes the result back to the register.
Example:
ADD R1, R2, R3 -> R1 = R2 + R3
SUB R4, R5, R6 -> R4 = R5 - R6
LOAD R7, [A] -> loads memory data into register R7
Because instructions overlap in execution, throughput increases compared to a non-pipelined design.
PROCEDURE:-
Define the instruction format for ADD, SUB, and LOAD.
Design each pipeline stage separately:
Instruction Fetch unit
Instruction Decode unit
Execute unit
Write Back unit
Add pipeline registers between stages.
Create register file and simple memory unit.
Write control logic for instruction decoding.
Simulate the processor using sample instructions.
Observe stage-by-stage execution for multiple clock cycles.
Verify correct output values in registers.
OUTPUT WAVEFORM:-
<img width="752" height="379" alt="Image" src="https://github.com/user-attachments/assets/a9c4ad03-7149-4bc9-8dbc-3823f07d7033" />
RTL SCHEMATIC DIAGRAM:-
<img width="748" height="386" alt="Image" src="https://github.com/user-attachments/assets/f3c5d96a-430a-412e-8590-03614aa6a8d4" />
RESULT:-The 4-stage pipelined processor was successfully designed and simulated. The pipeline executed basic instructions correctly and demonstrated parallel stage operation.
