package p;
  typedef struct packed { logic a; } s0_t;
endpackage
interface bif #(parameter type T = p::s0_t) ();
  T u;
endinterface
module dut (output logic o);
  bif b ();
  assign o = b.u.a;
endmodule
