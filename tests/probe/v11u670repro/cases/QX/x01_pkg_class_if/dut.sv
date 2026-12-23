package pk;
  class C;
    extern function int f(int a);
  endclass
  function int C::f(int a);
    int b;
    b = a;
    if (b != 0) b--;
    return b;
  endfunction
endpackage
module top;
  initial begin pk::C c = new; void'(c.f(1)); end
endmodule
