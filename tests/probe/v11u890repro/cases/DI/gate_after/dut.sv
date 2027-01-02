module top(input a, output b);
  buf #rg g (b, a);
  reg [3:0] rg;
endmodule
