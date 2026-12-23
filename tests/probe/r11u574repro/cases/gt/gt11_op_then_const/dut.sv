module dut(input logic a, b, en_a, en_b, output wire y, output wire n1);
  bufif1 g2(y, b, en_b & ~en_a);
  notif1 g3(n1, a, 1'b1);
endmodule
