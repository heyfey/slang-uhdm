module dut(input logic a, en, eb, output wire y);
  and g(y, a, eb & ~en);
endmodule
