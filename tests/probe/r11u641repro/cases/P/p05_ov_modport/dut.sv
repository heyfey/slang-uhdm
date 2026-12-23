interface bif #(parameter int W = 8) ();
  logic [W-1:0] d;
  modport s (input d);
endinterface
module c (bif.s inp, output logic o);
  assign o = inp.d[0];
endmodule
module dut (output logic o);
  bif #(.W(16)) b ();
  c u (.inp(b), .o(o));
endmodule
