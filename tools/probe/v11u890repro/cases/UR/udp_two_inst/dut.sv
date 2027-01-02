module top(input a, output b, c);
  u1 #(5) g1 (b, a), g2 (c, a);
endmodule
primitive u1(output o, input i);
  table 0 : 1; 1 : 0; endtable
endprimitive
