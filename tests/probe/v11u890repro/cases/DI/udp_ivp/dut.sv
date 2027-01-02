module top(input a, output b);
  parameter P = 3;
  integer iv = P;
  u1 #(iv) g (b, a);
endmodule
primitive u1(output o, input i);
  table 0 : 1; 1 : 0; endtable
endprimitive
