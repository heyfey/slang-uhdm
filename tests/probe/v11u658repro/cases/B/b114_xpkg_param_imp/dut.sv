package cfg;
  parameter int W = 4;
endpackage
package regs;
  import cfg::*;
  typedef enum logic [1:0] {OP_A, OP_B, OP_C} op_e;
  typedef op_e [0:W+1] slots_t;
endpackage
module dut;
  regs::slots_t q;
endmodule
