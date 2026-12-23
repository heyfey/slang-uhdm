interface bif #(parameter type T = logic [3:0]) ();
  T u;
endinterface
module c (bif inp, output logic o);
  assign o = ^inp.u;
endmodule
module dut (output logic o);
  bif #(.T(logic [7:0])) b ();
  c u (.inp(b), .o(o));
endmodule
