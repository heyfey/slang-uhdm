package regs;
  typedef enum logic [1:0] {OP_A, OP_B, OP_C='h2} op_e;
  typedef op_e [0:OP_C+1] slots_t;
endpackage
module dut;
  regs::slots_t q;
endmodule
