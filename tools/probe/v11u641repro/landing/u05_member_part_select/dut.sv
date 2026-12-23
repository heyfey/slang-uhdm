interface bif #(parameter type T = logic [7:0]) ();
  T u;
endinterface
module c (bif inp, output logic [3:0] o);
  assign o = inp.u[5:2];
endmodule
module dut (output logic [3:0] o);
  bif b ();
  c u (.inp(b), .o(o));
endmodule
