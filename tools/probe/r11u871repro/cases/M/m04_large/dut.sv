// LargeModuleParameter: a 256-bit parameter with no default, overridden by an unsized decimal.
module dut #(parameter logic [255:0] P) ();
endmodule
module top;
  dut #(.P(1)) d1();
endmodule
