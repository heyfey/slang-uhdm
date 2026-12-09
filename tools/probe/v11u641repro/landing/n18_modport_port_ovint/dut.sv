interface bif #(parameter type T = logic) ();
  T u;
  modport rd (input u);
endinterface
module c (bif.rd inp, output logic o);
  assign o = ^inp.u;
endmodule
module dut (output logic o);
  bif #(.T(int)) b ();
  c u (.inp(b), .o(o));
endmodule
