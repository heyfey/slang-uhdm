module top(input a, output b);
  parameter P = 2;
  parameter Q = 3;
  u1 #(P,Q) g (b, a);
endmodule
primitive u1(output o, input i);
  table 0 : 1; 1 : 0; endtable
endprimitive
