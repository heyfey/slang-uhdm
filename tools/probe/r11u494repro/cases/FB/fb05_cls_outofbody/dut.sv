package p;
  class C;
    extern function int f(int x);
    extern function int g(int x);
    virtual function automatic int h(int x);
      int t;
      t = x;
      return t;
    endfunction
    protected function automatic int k(int x);
      int t;
      t = x;
      return t;
    endfunction
  endclass
  function automatic int C::f(int x);
    int t;
    t = x + 1;
    return t;
  endfunction
  function int C::g(int x);
    int t;
    t = x + 1;
    return t;
  endfunction
endpackage
module dut;
  initial begin p::C c; c = new; void'(c.f(1)); end
endmodule
