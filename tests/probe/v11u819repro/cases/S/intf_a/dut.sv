interface bi #(parameter int PN = 2) ();
  logic [(4'd1 << 3):0] d;
endinterface
module dut (output logic o);
  bi b ();
  assign o = b.d[0];
endmodule
