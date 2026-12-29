primitive p_inv (q, a);
  output q;
  input a;
  table
    0 : 1;
    1 : 0;
  endtable
endprimitive
module top(input a, output y);
  p_inv #(0.5) u0 (y, a);
endmodule
