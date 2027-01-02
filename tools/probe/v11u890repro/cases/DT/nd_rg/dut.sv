module top(input a, output b);
  reg [3:0] rg;
  wire #rg w = a;
  assign b = w;
endmodule
