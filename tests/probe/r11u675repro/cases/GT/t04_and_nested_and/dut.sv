module dut(input logic a, en, eb, ec, output wire y);
  bufif1 g(y, a, eb & (en & ec));
endmodule
