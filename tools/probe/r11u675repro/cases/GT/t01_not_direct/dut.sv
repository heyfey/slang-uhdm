module dut(input logic a, en, output wire y);
  bufif1 g(y, a, ~en);
endmodule
