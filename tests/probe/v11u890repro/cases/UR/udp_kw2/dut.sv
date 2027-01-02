`begin_keywords "1800-2017"
module top(input a, output b);
  u1 #(5) g (b, a);
endmodule
primitive u1(output o, input i);
  table 0 : 1; 1 : 0; endtable
endprimitive
`end_keywords
