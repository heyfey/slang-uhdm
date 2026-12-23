primitive pand(output o, input a, input b);
  table
    0 ? : 0;
    ? 0 : 0;
    1 1 : 1;
  endtable
endprimitive
module top(input m0, input m1, output r);
  pand up({r}, m0, m1);
endmodule
