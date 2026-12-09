interface bif #(parameter int W = 8, parameter type T = logic) ();
  logic [W-1:0] d;
  T u;
endinterface
module c (bif inp, output logic o);
  assign o = inp.d[0];
endmodule
module dut (output logic o);
  bif #(.W(16)) b ();
  c u (.inp(b), .o(o));
endmodule
