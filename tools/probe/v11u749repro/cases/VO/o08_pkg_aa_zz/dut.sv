package p;
  interface class aa_if;
    typedef int T;
  endclass
  class zz_c;
    function void f(aa_if::T a);
    endfunction
  endclass
endpackage
module top ();
  import p::*;
endmodule
