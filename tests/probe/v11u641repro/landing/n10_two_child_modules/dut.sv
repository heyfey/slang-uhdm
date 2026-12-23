interface bif #(parameter type T = int) ();
  T u;
endinterface
module c1 (bif inp, output logic o);
  assign o = ^inp.u;
endmodule
module c2 (bif inp, output logic o);
  assign o = &inp.u;
endmodule
module dut (output logic [1:0] o);
  bif b ();
  c1 u1 (.inp(b), .o(o[0]));
  c2 u2 (.inp(b), .o(o[1]));
endmodule
