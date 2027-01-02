module top(input a, output b);
  assign #rg b = a;
  reg [3:0] rg;
endmodule
