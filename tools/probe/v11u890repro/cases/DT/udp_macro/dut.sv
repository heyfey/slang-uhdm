`define DL 3
module top(input a, output b);
  u1 #`DL g (b, a);
endmodule
primitive u1(output o, input i);
  table 0 : 1; 1 : 0; endtable
endprimitive
