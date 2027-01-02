module sub(input a, output b);
  reg [3:0] rg;
  wire [3:0] wn;
  buf #(rg, wn) g (b, a);
endmodule
module top(input a, output b, c, d);
  sub u1(a, b);
  sub u2(a, c);
  sub u3(a, d);
endmodule
