module top(input a, output b);
  reg [3:0] rg;
  buf #(rg[1]) g (b, a);
endmodule
