module top(input a, output b);
  reg [3:0] iv = 2;
  u1 #(iv) g (b, a);
endmodule
primitive u1(output o, input i);
  table 0 : 1; 1 : 0; endtable
endprimitive
