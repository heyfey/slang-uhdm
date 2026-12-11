module dut(input logic a, b, c, en, output wire y);
  bufif1 g(y, b & a, en);
endmodule
