package pk;
  typedef logic [3:0] mubi_t;
endpackage
module top import pk::*; (input logic clk, input mubi_t a, output mubi_t o);
  typedef struct packed {
    logic  v;
    mubi_t m;
  } s_t;
  assign o = a;
endmodule
