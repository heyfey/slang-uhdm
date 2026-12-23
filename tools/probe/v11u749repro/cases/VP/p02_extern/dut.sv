module top ();
  class C;
    typedef int T;
    extern function void f(T a);
  endclass
  function void C::f(T a);
  endfunction
endmodule
