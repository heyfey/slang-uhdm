package regs;
  parameter int WIDTH = 4;
  typedef union packed {logic [1:0] f; logic [1:0] g;} op_e;
  typedef op_e [0:WIDTH+1] slots_t;
endpackage
module dut;
  regs::slots_t q;
endmodule
