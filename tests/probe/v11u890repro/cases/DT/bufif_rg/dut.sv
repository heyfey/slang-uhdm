module top(input a, output b);
  reg [3:0] rg;
  bufif1 #rg g (b, a, a);
endmodule
