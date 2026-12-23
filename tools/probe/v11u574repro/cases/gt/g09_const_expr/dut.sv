module dut(input logic a, output wire o1, o2);
  and g1(o1, a, 1'b1 & 1'b0);
  or  g2(o2, a, (1'b1));
endmodule
