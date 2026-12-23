interface bif #(parameter type T = logic) ();
  localparam int L = 3;
  T u;
endinterface
module c (bif inp, output logic o);
  assign o = inp.u;
endmodule
module dut (output logic o);
  bif b ();
  c u (.inp(b), .o(o));
endmodule
