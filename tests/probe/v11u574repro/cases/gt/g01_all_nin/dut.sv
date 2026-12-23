module dut(input logic a, output wire o1, o2, o3, o4, o5, o6);
  and  g1(o1, a, 1'b1);
  or   g2(o2, 1'b0, a);
  nand g3(o3, a, 1);
  nor  g4(o4, a, 1'b0);
  xor  g5(o5, a, 1'b1);
  xnor g6(o6, a, 1'b1);
endmodule
