package p;
  typedef enum logic [1:0] { A, B, C } en_t;
  typedef struct packed { en_t [3:0] f; logic g; } s_t;
endpackage
module dut import p::*; (input logic d, output s_t o);
  always_comb begin
    o = '0;
    foreach (o.f[i]) o.f[i] = d ? B : A;
  end
endmodule
