package regs;
  parameter int WIDTH = 4;
  typedef enum logic [1:0] {OP_A, OP_B, OP_C} op_e;
  typedef op_e [0:WIDTH*4'd2] slots_t;
endpackage
module sub;
  import regs::*;
  slots_t q;
endmodule
module dut;
  if (1) begin : g
    sub u ();
  end
  sub v ();
endmodule
