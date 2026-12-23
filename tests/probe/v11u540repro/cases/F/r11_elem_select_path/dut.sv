package p;
  typedef struct packed { logic a; logic b; } e_t;
  typedef struct packed { e_t [3:0] f; } s_t;
endpackage
module dut import p::*; (input logic d, output s_t o [2]);
  always_comb begin
    o[0] = '0; o[1] = '0;
    foreach (o[0].f[i]) o[0].f[i].a = d;
  end
endmodule
