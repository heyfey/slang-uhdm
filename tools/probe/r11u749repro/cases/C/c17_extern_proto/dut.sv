module top ();
  class C;
    typedef int int_t;
    extern virtual function void f(int_t a);
  endclass
  function void C::f(int_t a);
  endfunction
endmodule
