module top(input a, output b);
  wire [3:0] wn;
  u1 #(wn) g (b, a);
endmodule
primitive u1(output o, input i);
  table 0 : 1; 1 : 0; endtable
endprimitive
