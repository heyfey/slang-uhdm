// v11u502 VS: an extern class method defined paren-less outside the class, fixed and dynamic locals, init.
module top;
  class C;
    int n;
    extern function int m();
  endclass
  function int C::m;
    int fx [2];
    int d [];
    int k = 1;
    fx[k] = 2; d = new[k];
    return fx[1] + d.size();
  endfunction
  C c;
  initial begin c = new; c.n = c.m(); end
endmodule
