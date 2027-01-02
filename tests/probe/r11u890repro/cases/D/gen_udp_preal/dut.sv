module top(input a, output b);
  if (1) begin : g
    u1 #(0.1) q (b, a);
  end
endmodule
primitive u1(output o, input i);
  table 0 : 1; 1 : 0; endtable
endprimitive
