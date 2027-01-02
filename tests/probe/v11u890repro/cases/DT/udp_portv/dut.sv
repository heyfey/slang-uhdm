module top(input a, input [3:0] d, output b);
  u1 #d g (b, a);
endmodule
primitive u1(output o, input i);
  table 0 : 1; 1 : 0; endtable
endprimitive
