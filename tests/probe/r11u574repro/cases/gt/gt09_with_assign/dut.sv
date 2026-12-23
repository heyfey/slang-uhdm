module dut(input logic a, output wire y, output wire n1);
  wire bus;
  assign y = bus;
  notif1 g3(n1, a, 1'b1);
endmodule
