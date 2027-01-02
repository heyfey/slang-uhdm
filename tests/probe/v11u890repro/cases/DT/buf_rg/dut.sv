module top(input a, output b);
  reg [3:0] rg;
  buf #rg g (b, a);
endmodule
