module top ();
  interface class a_if;
    typedef int T;
  endclass
  interface class b_if;
    typedef logic [3:0] T;
  endclass
  class C;
    function void f(a_if::T x, b_if::T y);
    endfunction
    function b_if::T g(a_if::T x);
      return 0;
    endfunction
  endclass
endmodule
