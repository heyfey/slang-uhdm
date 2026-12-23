module dut(input logic a, en, eb, output wire y);
  assign y = a & (eb & ~en);
endmodule
