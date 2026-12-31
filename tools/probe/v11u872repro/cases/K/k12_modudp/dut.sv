module u(output o, input a);
  assign o = a;
endmodule
primitive u(o, a);
  output o;
  input a;
  table
    0 : 1;
    1 : 0;
  endtable
endprimitive
module top(input a, output o);
  u g(o, a);
endmodule
