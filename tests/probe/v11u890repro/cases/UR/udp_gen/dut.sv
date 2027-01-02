module top(input a, output b);
  wire [2:0] bb;
  for (genvar k = 0; k < 3; k++) begin : gg
    u1 #(5) g (bb[k], a);
  end
endmodule
primitive u1(output o, input i);
  table 0 : 1; 1 : 0; endtable
endprimitive
