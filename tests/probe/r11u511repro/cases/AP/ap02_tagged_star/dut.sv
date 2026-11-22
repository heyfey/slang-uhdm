// § anyPatternVar511
module top();
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u_t;
  u_t t;
  logic z;
  always_comb if (t matches tagged b .*) z = 1; else z = 0;
endmodule
