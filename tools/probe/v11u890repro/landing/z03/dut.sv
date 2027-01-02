// landing 890 z03: delays of gate and UDP instances
primitive mux_u (output o, input a, input b, input s);
  table
    0 ? 0 : 0;
    1 ? 0 : 1;
    ? 0 1 : 0;
    ? 1 1 : 1;
  endtable
endprimitive
module dut #(parameter G = 2) (input a, input b, input s, output o0, output o1, output o2, output o3, output o4,
                              output o5, output o6);
  real d;
  and   #3 g0 (o0, a, b);
  or    #(3) g1 (o1, a, b);
  nand  #(G) g2 (o2, a, b);
  xor   #(G, G + 1) g3 (o3, a, b);
  bufif1 #(1, 2, 3) g4 (o4, a, s);
  mux_u #(0.5) u0 (o5, a, b, s);
  mux_u #(G, 0) u1 (o6, a, b, s);
endmodule
