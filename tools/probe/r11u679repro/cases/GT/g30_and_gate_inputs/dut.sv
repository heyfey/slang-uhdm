module dut(input logic a, b, c, en, output wire y);
  and g(y, a & en, b);
endmodule
