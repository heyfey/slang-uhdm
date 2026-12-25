primitive inv_p(output o, input i);
  table 0 : 1; 1 : 0; endtable
endprimitive
module top(input a, output y);
  (* k = "v" *) inv_p u(y, a);
endmodule
