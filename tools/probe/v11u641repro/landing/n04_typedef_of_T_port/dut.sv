interface bif #(parameter type T = logic) ();
  typedef T alias_t;
  alias_t u;
endinterface
module c (bif inp, output logic o);
  assign o = inp.u;
endmodule
module dut (output logic o);
  bif b ();
  c u (.inp(b), .o(o));
endmodule
