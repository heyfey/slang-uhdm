interface bif #(parameter type T = int) ();
  T u [2];
endinterface
module c (bif inp, output logic o);
  assign o = ^inp.u[0];
endmodule
module dut (output logic o);
  bif b ();
  c u (.inp(b), .o(o));
endmodule
