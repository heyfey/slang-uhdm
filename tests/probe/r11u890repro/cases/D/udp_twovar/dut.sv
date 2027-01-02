module top(input a, output b);
  integer iv;
  u1 #(iv,2) g (b, a);
endmodule
primitive u1(output o, input i);
  table 0 : 1; 1 : 0; endtable
endprimitive
