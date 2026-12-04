module dut(input logic a, input logic en, output wire o1, o2, o3, o4);
  bufif0 g1(o1, 1'b1, en);
  bufif1 g2(o2, a, 1'b1);
  notif0 g3(o3, 1'b0, en);
  notif1 g4(o4, a, 1'b0);
endmodule
