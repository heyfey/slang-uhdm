package regs;
  parameter int WIDTH = 4;
  typedef struct packed {logic [1:0] f;} op_e;
  typedef op_e [0:WIDTH+1] slots_t;
endpackage
module dut;
  regs::slots_t q;
endmodule
