primitive inv1(o, i);
  output o; input i;
  table 0 : 1; 1 : 0; endtable
endprimitive
module top(input [7:0] in, output [7:0] out);
  parameter N = 8;
  inv1 U[N-1:0] (out, in);
endmodule
