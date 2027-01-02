module top(input a, output b);
  s u(.a(a), .b(b));
endmodule
module s(input a, output b);
  real rv;
  u1 #(rv, 0) g (b, a);
endmodule
primitive u1(output o, input i);
  table 0 : 1; 1 : 0; endtable
endprimitive
