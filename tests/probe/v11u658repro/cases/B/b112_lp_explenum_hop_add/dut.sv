package regs;
  typedef enum logic [1:0] {OP_A, OP_B, OP_C=2} op_e;
  localparam op_e LAST = OP_C;
  typedef op_e [0:LAST+1] slots_t;
endpackage
module dut;
  regs::slots_t q;
endmodule
