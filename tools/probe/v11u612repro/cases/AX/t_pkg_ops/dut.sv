package pk;
  localparam int A = 5, B = 3;
endpackage
module top(output int o);
  localparam int P = pk::A -> pk::B;
  assign o = P;
endmodule
