module top(input a, output b);
  time tv;
  u1 #(tv) g (b, a);
endmodule
primitive u1(output o, input i);
  table 0 : 1; 1 : 0; endtable
endprimitive
