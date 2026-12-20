package pk;
  typedef union packed { logic [7:0] a; logic [7:0] b; } u_t;
  parameter u_t P = 8'h3C;
endpackage
module top(output pk::u_t o);
  always_comb o = pk::P;
endmodule
