module dut(input logic a, en, eb, output wire y);
  bufif1 g(y, a, eb & ~en);
endmodule
