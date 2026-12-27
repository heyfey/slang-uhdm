module top(output logic [63:0] o);
  logic [1:0][31:0] a;
  typedef struct packed { logic [7:0] x; logic [3:0] y; } s_t;
  s_t sv;
  always_comb a[0] = $bits(sv.x)'(1);
  always_comb a[1] = 0;
  assign o = a;
endmodule
