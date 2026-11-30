// ALU Decoder (Lab 2)
// Maps ALUOp, funct3, op[5] and funct7[5] to the 3-bit ALUControl signal.

module aludec(input  logic       opb5,
              input  logic [2:0] funct3,
              input  logic       funct7b5,
              input  logic [1:0] ALUOp,
              output logic [2:0] ALUControl);

  // Inverted inputs
  logic nA1, nA0, nF2, nF0;

  not n0(nA1, ALUOp[1]);
  not n1(nA0, ALUOp[0]);
  not n2(nF2, funct3[2]);
  not n3(nF0, funct3[0]);

  // ALUControl[2] = A1⋅ ~A0⋅ ~F2⋅ F1 ⋅ ~F0'   (slt)
  and g2(ALUControl[2], ALUOp[1], nA0, nF2, funct3[1], nF0);

  // ALUControl[1] = A1 ⋅ ~A0 ⋅ F2 ⋅ F1        (or, and)
  and g1(ALUControl[1], ALUOp[1], nA0, funct3[2], funct3[1]);

  // ALUControl[0] = ~A1 ⋅ A0 + A1 ⋅ ~A0 ⋅ ~F0 (F1 + ~F2 ⋅ op5 ⋅ f7)
  logic t0, t1, t2, t3;

  and a0(t0, nA1, ALUOp[0]);                 // ALUOp = 01 (branch subtract)
  and a1(t1, nF2, opb5, funct7b5);           // funct3 = 0x0 with op5 = f7 = 1 (R-type sub)
  or  o0(t2, funct3[1], t1);                 // ...or funct3[1] set (slt, or)
  and a2(t3, ALUOp[1], nA0, nF0, t2);        // only when ALUOp = 10 and funct3[0] = 0
  or  o1(ALUControl[0], t0, t3);

endmodule
