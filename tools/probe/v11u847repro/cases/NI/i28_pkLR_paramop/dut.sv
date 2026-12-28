package pk;
  typedef logic [3:0] t_t;
endpackage
module top;
  localparam P = 3;
  wire pk::t_t dv = P + 1;
endmodule
