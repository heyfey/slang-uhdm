module m(input a, input b, input c, input [3:0] v, output y, output z);
  function automatic logic f(logic q); return q; endfunction
  or g1 (y, a ? b : c, c);
endmodule
