// ALU Decoder (Lab 2)
// Maps ALUOp, funct3, op[5] and funct7[5] to the 3-bit ALUControl signal.
//
//  ALUOp | funct3 | {opb5,funct7b5} | ALUControl | Operation
//  ------+--------+-----------------+------------+----------
//   00   |  x     |  x              |  000       | add
//   01   |  x     |  x              |  001       | subtract
//   10   |  000   |  00, 01, 10     |  000       | add
//   10   |  000   |  11             |  001       | subtract
//   10   |  010   |  x              |  101       | slt
//   10   |  110   |  x              |  011       | or
//   10   |  111   |  x              |  010       | and
//   (all other input combinations)  |  000       | unused
//
// Implement structurally: built-in gates (and/or/not/xor ...) or & | ~ operators.

module aludec(input  logic       opb5,
              input  logic [2:0] funct3,
              input  logic       funct7b5,
              input  logic [1:0] ALUOp,
              output logic [2:0] ALUControl);

  // TODO: structural SystemVerilog body goes here

endmodule
