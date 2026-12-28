module y04(input logic [3:0] a, output logic u, output int n);
  typedef struct { int x = 5; logic [3:0] y = 4'hA; byte z; } s_t;
  s_t s;
  assign u = $isunknown(a) | $isunknown(s.y);
  assign n = $countones(a) + s.x;
  int k = $bits(s.y);
endmodule
