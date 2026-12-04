class B;
  int r;
  function void m(int a = 1, int b = 2); r = a + b; endfunction
endclass
class D extends B;
  function void n();
    this.m(, 5);
    super.m(, 6);
    m(, 7);
  endfunction
endclass
module top;
  D o;
  initial begin o = new; o.n(); end
endmodule
