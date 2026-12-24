// § forInitPathBaseLhs825: the same class property without `this` (the pair of f05_this)
module top(output int o);
  class c;
    int k;
    function int run(); int n = 0; for (k = 0; k < 3; k++) n++; return n; endfunction
  endclass
  initial begin c h = new; o = h.run(); end
endmodule
