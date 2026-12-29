module top(input a, input b, output y1, output y2, output y3, output y4, output y5, output wire z);
  parameter D = 2;
  and #(3) g1(y1, a, b);
  or #(1.5) g2(y2, a, b);
  nand #(1, 2) g3(y3, a, b);
  bufif1 #(1:2:3, 4, 5) g4(y4, a, b);
  xor (strong0, weak1) #4 g5(y5, a, b);
  wire #(2) w = a & b;
  wire #(1.25, 2.5) w2 = a | b;
  assign #(7) z = w ^ w2;
endmodule
