package p;
  typedef struct packed { logic a; logic b; } e_t;
  typedef struct packed { e_t [3:0][1:0] f; } s_t;
endpackage
module dut import p::*; (input logic d, output s_t o);
  always_comb begin
    o = '0;
    foreach (o.f[i,j]) o.f[i][j].a = d;
  end
endmodule
