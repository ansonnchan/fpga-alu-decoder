// Self-checking testbench for aludec.
// Reads testbench.tv, where each line is:
//   ALUOp[1:0] funct3[2:0] opb5 funct7b5 _ ALUControlExpected[2:0]
// Inputs are applied 1 time unit after each rising clock edge and the
// output is checked on the falling edge.

module testbench();
  logic        clk, reset;

  // Declared in the order the lab wants them shown in the waveform
  logic [1:0]  ALUOp;
  logic [2:0]  funct3;
  logic        opb5, funct7b5;
  logic [2:0]  ALUControl, ALUControlExpected;

  logic [31:0] vectornum, errors;
  logic [9:0]  testvectors[10000:0];   // 7 input bits + 3 output bits

  // Device under test
  aludec dut(.opb5(opb5), .funct3(funct3), .funct7b5(funct7b5),
             .ALUOp(ALUOp), .ALUControl(ALUControl));

  // Clock with a period of 10 time units
  always begin
    clk = 1; #5;
    clk = 0; #5;
  end

  // Load vectors and pulse reset
  initial begin
    $readmemb("testbench.tv", testvectors);
    vectornum = 0;
    errors    = 0;
    reset = 1; #22;
    reset = 0;
  end

  // Apply the next vector shortly after the rising edge
  always @(posedge clk) begin
    #1;
    {ALUOp, funct3, opb5, funct7b5, ALUControlExpected} = testvectors[vectornum];
  end

  // Check the result on the falling edge
  always @(negedge clk)
    if (~reset) begin
      if (ALUControl !== ALUControlExpected) begin
        $display("Error: ALUOp=%b funct3=%b opb5=%b funct7b5=%b",
                 ALUOp, funct3, opb5, funct7b5);
        $display("  ALUControl = %b (%b expected)", ALUControl, ALUControlExpected);
        errors = errors + 1;
      end
      vectornum = vectornum + 1;
      if (testvectors[vectornum] === 10'bx) begin
        $display("%d tests completed with %d errors", vectornum, errors);
        $stop;
      end
    end
endmodule
