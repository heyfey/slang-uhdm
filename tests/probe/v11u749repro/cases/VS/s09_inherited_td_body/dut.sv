module top ();
  class B;
    typedef int T;
  endclass
  class C extends B;
    function void f(T a);
    endfunction
  endclass
endmodule
