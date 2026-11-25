package p;
  typedef struct packed { logic [3:0][1:0] f; logic g; } s_t;
endpackage
module dut import p::*; (input logic d, output s_t o);
  always_comb begin
    o = '0;
    foreach (o.f[i]) o.f[i][0] = d;
  end
endmodule
