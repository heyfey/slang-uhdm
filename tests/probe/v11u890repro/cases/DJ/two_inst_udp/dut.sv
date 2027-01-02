module sub(input a, output b);
  reg [3:0] rg;
  u1 #(rg, 2) g (b, a);
endmodule
module top(input a, output b, c);
  sub u1(a, b);
  sub u2(a, c);
endmodule
primitive u1(output o, input i);
  table 0 : 1; 1 : 0; endtable
endprimitive
