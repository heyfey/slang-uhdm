// § anyPatternVar511
module top();
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u_t;
  u_t t;
  logic [7:0] z;
  always_comb if (t matches tagged b .q) z = q; else z = 8'd0;
endmodule
