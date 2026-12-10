package regs;
  parameter int WIDTH = 4;
  typedef enum logic [1:0] {OP_A, OP_B, OP_C} op0_e;
  typedef op0_e op_e;
  typedef op_e [0:WIDTH-1] slots_t;
endpackage
module dut;
  regs::slots_t q;
endmodule
