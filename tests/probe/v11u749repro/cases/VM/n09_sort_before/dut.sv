module top ();
  interface class zz_if;
    typedef int T;
  endclass
  class aa_c;
    function void f(zz_if::T a);
    endfunction
  endclass
endmodule
