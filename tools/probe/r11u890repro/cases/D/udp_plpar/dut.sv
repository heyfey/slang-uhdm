module top(input a, output b);
  localparam L = 3;
  u1 #(L) g (b, a);
endmodule
primitive u1(output o, input i);
  table 0 : 1; 1 : 0; endtable
endprimitive
