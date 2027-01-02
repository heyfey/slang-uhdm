module top(input a, output b);
  reg [3:0] rg;
  reg r;
  initial begin #rg r = a; end
endmodule
