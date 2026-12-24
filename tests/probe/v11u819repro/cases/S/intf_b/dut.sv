interface bi #(parameter int PN = 2) ();
  logic [(PN << 1):0] d;
endinterface
module dut (output logic o);
  bi b ();
  assign o = b.d[0];
endmodule
