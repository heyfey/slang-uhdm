class cfg;
  parameter int WIDTH = 4;
  typedef enum logic [1:0] {OP_A, OP_B, OP_C} op_e;
  typedef op_e [0:WIDTH-1] slots_t;
  slots_t q;
endclass
module dut;
  cfg c;
endmodule
