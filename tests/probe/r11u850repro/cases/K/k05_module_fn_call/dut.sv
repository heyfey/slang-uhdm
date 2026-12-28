// § classCallNoFold850 pair of k01: a module function's call folds (equal before the law)
module top(input int i, output int a);
  function automatic int g(int x); return x + 1; endfunction
  assign a = g(3);
endmodule
