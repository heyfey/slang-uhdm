// gate primitive arrays and a UDP array, ordered lists
primitive mux2 (o, s, a, b);
  output o; input s, a, b;
  table
    0 0 ? : 0; 0 1 ? : 1; 1 ? 0 : 0; 1 ? 1 : 1;
  endtable
endprimitive
module top(input [3:0] a, b, input s, output [3:0] y, z, m);
  and g [3:0] (y, a, b);
  nand h [3:0] (z, a, b);
  mux2 u [3:0] (m, s, a, b);
endmodule
