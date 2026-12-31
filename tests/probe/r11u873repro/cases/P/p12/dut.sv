package pk;
  typedef struct packed { logic x; logic [2:0] y; } s_t;
endpackage
module sub(a);
  parameter n = 2;
  output pk::s_t [n-1:0] a;
  always_comb a[0].x = 1'b0;
endmodule
module top;
  pk::s_t [1:0] a;
  sub u(.a);
endmodule
