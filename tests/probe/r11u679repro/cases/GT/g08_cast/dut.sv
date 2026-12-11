module dut(input logic a, b, c, en, output wire y);
  bufif1 g(y, a, 1'(b & en));
endmodule
