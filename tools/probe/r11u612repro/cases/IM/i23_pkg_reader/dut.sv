package pk;
  localparam int A = 1, B = 0;
  localparam int P = A -> B;
endpackage
module top(output int o);
  localparam int Q = pk::P + 1;
  assign o = Q;
endmodule
