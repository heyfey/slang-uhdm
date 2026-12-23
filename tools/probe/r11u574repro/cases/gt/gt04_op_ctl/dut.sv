module dut(input logic a, b, output wire y);
  and g(y, a, a & b);
endmodule
