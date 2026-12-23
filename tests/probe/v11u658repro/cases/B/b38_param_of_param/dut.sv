package regs;
  parameter int WIDTH = 4;
  parameter int DEPTH = WIDTH-1;
  typedef enum logic [1:0] {OP_A, OP_B, OP_C} op_e;
  typedef op_e [0:DEPTH+1] slots_t;
endpackage
module dut;
  regs::slots_t q;
endmodule
