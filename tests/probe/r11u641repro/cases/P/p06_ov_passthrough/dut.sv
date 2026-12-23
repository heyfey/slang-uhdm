interface bif #(parameter int W = 8) ();
  logic [W-1:0] d;
endinterface
module c (bif inp, output logic o);
  assign o = inp.d[0];
endmodule
module mid (bif inp, output logic o);
  c u (.inp(inp), .o(o));
endmodule
module dut (output logic o);
  bif #(.W(16)) b ();
  mid m (.inp(b), .o(o));
endmodule
