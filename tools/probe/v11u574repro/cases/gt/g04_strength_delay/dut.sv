module dut(input logic a, output wire o1, o2);
  and (strong0, weak1) #(2, 3) g1(o1, a, 1'b1);
  bufif1 (pull0, pull1) #1 g2(o2, 1'b1, a);
endmodule
