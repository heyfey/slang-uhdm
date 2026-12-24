// § forInitPathBaseLhs825: a class property through `this` as the for-init target
module top(output int o);
  class c;
    int k;
    function int run(); int n = 0; for (this.k = 0; this.k < 3; this.k++) n++; return n; endfunction
  endclass
  initial begin c h = new; o = h.run(); end
endmodule
