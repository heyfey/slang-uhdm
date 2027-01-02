module top(input a, output b);
  parameter real RP = 1.5;
  u1 #(RP) g (b, a);
endmodule
primitive u1(output o, input i);
  table 0 : 1; 1 : 0; endtable
endprimitive
