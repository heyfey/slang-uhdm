primitive inv_p(output o, input i);
  table 0 : 1; 1 : 0; endtable
endprimitive
module top(input [1:0] a, output [1:0] y);
  (* k *) inv_p u0(y[0], a[0]), u1(y[1], a[1]);
endmodule
