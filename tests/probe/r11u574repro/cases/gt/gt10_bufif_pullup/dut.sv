module dut(input logic a, en_a, output wire n1);
  wire bus;
  bufif1 g1(bus, a, en_a);
  pullup p(bus);
  notif1 g3(n1, a, 1'b1);
endmodule
