module dut(input logic a, b, c, en, output wire y);
  notif0 g(y, a, b | en);
endmodule
