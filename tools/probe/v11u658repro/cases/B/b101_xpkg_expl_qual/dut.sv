package ops;
  typedef enum logic [1:0] {OP_A, OP_B, OP_C=2} op_e;
endpackage
package regs;
  typedef ops::op_e [0:ops::OP_C+1] slots_t;
endpackage
module dut;
  regs::slots_t q;
endmodule
