interface bif #(parameter type T = shortint) ();
  T u;
endinterface
module c (bif inp, output logic o);
  always_comb o = ^inp.u;
endmodule
module dut (output logic o);
  bif b ();
  c u (.inp(b), .o(o));
endmodule
