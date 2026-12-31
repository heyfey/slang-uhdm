primitive u(o, a);
  output o;
  input a;
  table
    0 : 1;
    1 : 0;
  endtable
endprimitive
primitive u(o, a);
  output o;
  input a;
  table
    0 : 0;
    1 : 1;
  endtable
endprimitive
module top(input a, output o);
  u g(o, a);
endmodule
