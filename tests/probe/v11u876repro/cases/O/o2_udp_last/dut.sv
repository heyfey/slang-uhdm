primitive u (output o, input i1, input i2);
  table
    0 0 : 0;
    0 1 : 1;
    1 0 : 1;
    1 1 : 1;
  endtable
endprimitive
module m(input a, input b, input c, input [3:0] v, output y, output z);
  function automatic logic f(logic q); return q; endfunction
  u u1 (y, b, ~a);
endmodule
