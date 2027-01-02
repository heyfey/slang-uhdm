module top(input a, output b);
  reg [3:0] rg;
  reg r;
  initial r = #rg a;
endmodule
