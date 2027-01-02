module top(input a, output b);
  u1 #(1:2:3, 4:5:6) g (b, a);
endmodule
primitive u1(output o, input i);
  table 0 : 1; 1 : 0; endtable
endprimitive
