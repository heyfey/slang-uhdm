package p;
  typedef struct packed { logic a; logic b; } e_t;
  typedef struct packed { e_t f; logic [3:0] g; } s_t;
endpackage
module dut import p::*; (input logic d, output s_t o);
  always_comb begin
    o = '0;
    foreach (o.g[i]) o.g[i] = d;
  end
endmodule
