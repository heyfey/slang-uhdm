package ops;
  typedef enum logic [1:0] {OP_A, OP_B, OP_C=2} op_e;
endpackage
package regs;
  import ops::*;
  typedef op_e [0:(OP_C)+1] slots_t;
endpackage
module dut;
  regs::slots_t q;
endmodule
