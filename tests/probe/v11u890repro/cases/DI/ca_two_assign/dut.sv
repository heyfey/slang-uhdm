module top(input a, output b, c);
  reg [3:0] rg;
  assign #rg b = a, c = a;
endmodule
