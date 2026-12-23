package regs;
  parameter int WIDTH = 4;
  typedef enum logic [1:0] {OP_A, OP_B, OP_C} op_e;
  typedef op_e [WIDTH+1:WIDTH-2] slots_t;
endpackage
module dut;
  regs::slots_t q;
endmodule
