module top(input a, output b);
  reg [3:0] rg;
  and #rg g (b, a, a);
endmodule
