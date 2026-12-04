module dut(input logic a, b, output wire n1, n0);
  notif1 g3(n1, a, 1'b1);
  notif0 g4(n0, b, 1'b0);
endmodule
