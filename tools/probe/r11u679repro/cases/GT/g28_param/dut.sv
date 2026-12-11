module dut #(parameter P = 1)(input logic a, b, en, output wire y);
  bufif1 g(y, a, b & en & P);
endmodule
