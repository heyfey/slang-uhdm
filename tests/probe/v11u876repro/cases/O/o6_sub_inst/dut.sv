module s(input a, input b, output y);
  or g1 (y, ~a, b);
endmodule
module m(input a, input b, input c, input [3:0] v, output y, output z);
  function automatic logic f(logic q); return q; endfunction
  s s1 (a, b, y);
  s s2 (b, c, z);
endmodule
