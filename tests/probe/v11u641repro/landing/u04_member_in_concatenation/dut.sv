interface bif #(parameter type T = logic) ();
  T u;
endinterface
module c (bif inp, output logic [7:0] o);
  assign o = {1'b0, inp.u};
endmodule
module dut (output logic [7:0] o);
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  bif #(.T(s_t)) b ();
  c u (.inp(b), .o(o));
endmodule
