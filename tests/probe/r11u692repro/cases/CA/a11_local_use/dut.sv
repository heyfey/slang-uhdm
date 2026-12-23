package p;
  class sh; int v; endclass
  class ty;
    typedef sh s_t;
  endclass
  class po;
    typedef ty::s_t a_t;
    function int f();
      a_t q;
      q = new;
      return q.v;
    endfunction
  endclass
endpackage
module top; import p::*; po h; endmodule
