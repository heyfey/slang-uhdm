module dut(input logic a, input logic c, output wire o1, o2, o3);
  nmos m1(o1, a, 1'b1);
  pmos m2(o2, 1'b0, c);
  cmos m3(o3, a, 1'b1, 1'b0);
endmodule
