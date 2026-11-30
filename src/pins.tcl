# Pin assignments for aludec on the Terasic DE10-Lite (10M50DAF484C7G).

#
#   SW6 SW5 | SW4 SW3 SW2 | SW1  | SW0       LEDR2 LEDR1 LEDR0
#   ALUOp   | funct3      | opb5 | funct7b5  ALUControl[2:0]

set pins {
  ALUOp[1]      PIN_A13
  ALUOp[0]      PIN_B12
  funct3[2]     PIN_A12
  funct3[1]     PIN_C12
  funct3[0]     PIN_D12
  opb5          PIN_C11
  funct7b5      PIN_C10
  ALUControl[2] PIN_A10
  ALUControl[1] PIN_A9
  ALUControl[0] PIN_A8
}

foreach {signal pin} $pins {
  set_location_assignment $pin -to $signal
  set_instance_assignment -name IO_STANDARD "3.3-V LVTTL" -to $signal
}

export_assignments
