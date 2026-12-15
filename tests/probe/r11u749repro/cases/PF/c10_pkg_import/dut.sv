package p;
  interface class ic;
    typedef bit [3:0] int_t;
    pure virtual function void f(int_t v);
  endclass
endpackage
module top ();
  import p::*;
  class K implements ic;
    virtual function void f(ic::int_t v);
    endfunction
  endclass
endmodule
