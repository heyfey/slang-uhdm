primitive inv_p(output o, input i);
  table 0 : 1; 1 : 0; endtable
endprimitive
module top(input [1:0] a, output [1:0] y);
  for (genvar i = 0; i < 2; i++) begin : g
    (* k *) inv_p u(y[i], a[i]);
  end
endmodule
