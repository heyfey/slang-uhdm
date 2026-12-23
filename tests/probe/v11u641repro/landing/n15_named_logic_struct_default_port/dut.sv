typedef struct packed { logic a; logic [5:0] b; } d_t;
interface bif #(parameter type T = d_t) ();
  T u;
endinterface
module c (bif inp, output logic o);
  assign o = inp.u.a;
endmodule
module dut (output logic o);
  bif b ();
  c u (.inp(b), .o(o));
endmodule
