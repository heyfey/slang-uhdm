interface bif #(parameter int W = 8, parameter type T = logic) ();
  T u;
endinterface
module c (bif inp, output logic o);
  assign o = inp.u;
endmodule
module dut (output logic o);
  bif #(.W(4)) b ();
  c u (.inp(b), .o(o));
endmodule
