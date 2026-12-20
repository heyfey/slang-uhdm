package pk;
  typedef union packed { logic [3:0] a; logic [3:0] b; } u_t;
  parameter u_t P = '0;
endpackage
module top(output pk::u_t o);
  assign o = pk::P;
endmodule
