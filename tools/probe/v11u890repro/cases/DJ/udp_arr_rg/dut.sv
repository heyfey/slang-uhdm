module top(input a, output b);
  reg [3:0] rg;
  wire [1:0] bb;
  u1 #(rg) g[1:0] (bb, {a, a});
endmodule
primitive u1(output o, input i);
  table 0 : 1; 1 : 0; endtable
endprimitive
