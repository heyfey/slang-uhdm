interface bif #(parameter type T = logic) ();
  T u;
endinterface
module c (bif inp, output logic o);
  assign o = inp.u[0];
endmodule
module dut (output logic o);
  bif #(.T(int)) b ();
  c u (.inp(b), .o(o));
endmodule
