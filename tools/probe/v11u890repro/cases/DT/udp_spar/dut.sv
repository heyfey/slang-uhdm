module top(input a, output b);
  specparam SP = 5;
  u1 #SP g (b, a);
endmodule
primitive u1(output o, input i);
  table 0 : 1; 1 : 0; endtable
endprimitive
