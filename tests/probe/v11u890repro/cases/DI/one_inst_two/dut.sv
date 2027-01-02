module sub(input a, output b);
  reg [3:0] rg;
  wire [3:0] wn;
  buf #(rg, wn) g (b, a);
endmodule
module top(input a, output b);
  sub u1(a, b);
endmodule
