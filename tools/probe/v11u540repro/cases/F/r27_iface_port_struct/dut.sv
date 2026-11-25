package p;
  typedef struct packed { logic a; logic b; } e_t;
  typedef struct packed { e_t [3:0] f; } s_t;
endpackage
interface bus_if; import p::*; s_t v; endinterface
module sub (bus_if b, input logic d);
  always_comb begin
    foreach (b.v.f[i]) b.v.f[i].a = d;
  end
endmodule
module dut (input logic d);
  bus_if u ();
  sub s (.b(u), .d(d));
endmodule
