primitive m (output o, input a, input b);
  table
    0 0 : 0;
    0 1 : 1;
    1 ? : 1;
  endtable
endprimitive
module top(input a, input b, input [3:0] c, output o);
  wire w;
  m u({w}, a, b);
endmodule
