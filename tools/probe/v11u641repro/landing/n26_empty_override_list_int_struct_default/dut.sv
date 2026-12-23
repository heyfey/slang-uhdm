typedef struct packed { int a; logic [5:0] b; } d_t;
interface bif #(parameter type T = d_t) ();
  T u;
endinterface
module dut (output logic o);
  bif #() b ();
  assign o = b.u.b[0];
endmodule
