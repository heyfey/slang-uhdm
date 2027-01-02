module top(input a, output b);
  reg [3:0] rg;
  assign #rg b = a;
endmodule
