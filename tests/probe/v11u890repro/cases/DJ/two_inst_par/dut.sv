module sub #(parameter W = 1)(input a, output b);
  reg [3:0] rg;
  buf #(rg, 2) g (b, a);
endmodule
module top(input a, output b, c);
  sub #(1) u1(a, b);
  sub #(2) u2(a, c);
endmodule
