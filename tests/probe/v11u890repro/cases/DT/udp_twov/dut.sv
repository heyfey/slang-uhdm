module top(input a, output b);
  integer iv = 1;
  wire [3:0] wn;
  u1 #(iv,wn) g (b, a);
endmodule
primitive u1(output o, input i);
  table 0 : 1; 1 : 0; endtable
endprimitive
