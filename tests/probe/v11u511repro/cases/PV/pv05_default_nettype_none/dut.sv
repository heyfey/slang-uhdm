`default_nettype none
module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  u t; logic [3:0] y;
  always_comb if (t matches tagged a .v) y = v; else y = 4'd0;
endmodule
`default_nettype wire
