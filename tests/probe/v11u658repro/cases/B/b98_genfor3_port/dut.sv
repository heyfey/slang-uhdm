package regs;
  parameter int WIDTH = 4;
  typedef enum logic [1:0] {OP_A, OP_B, OP_C} op_e;
  typedef op_e [0:WIDTH-1] slots_t;
endpackage
module sub (input regs::slots_t q);
endmodule
module dut;
  for (genvar i = 0; i < 3; i++) begin : g
    sub u (.q('0));
  end
endmodule
