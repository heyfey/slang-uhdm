module dut(output wire o1, o2, o3);
  buf  g1(o1, o2, 1'b1);
  not  g2(o3, 1'b0);
endmodule
