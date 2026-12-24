// § forInitPathBaseLhs825 does not reach: `super.k` (slang binds the property itself; golden: an unnamed int_var)
module top(output int o);
  class b; int k; endclass
  class c extends b;
    function int run(); int n = 0; for (super.k = 0; super.k < 3; super.k++) n++; return n; endfunction
  endclass
  initial begin c h = new; o = h.run(); end
endmodule
