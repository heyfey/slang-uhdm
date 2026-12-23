module m (input [1:0] i, output o);
  assign o = i[0];
endmodule
module top(input a, input b, input [3:0] c, output o);
  function automatic f(input x); return x; endfunction
  m u({a, f(b)}, o);
endmodule
