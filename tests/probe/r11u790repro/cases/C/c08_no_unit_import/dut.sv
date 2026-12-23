// § dottedPropOwnTsCopy790
// control: no $unit import of the home package (law 774's ground, equal on the base)
package up;
  class C;
    typedef bit edges_t[C];
    edges_t m_p;
    extern function void add(C w);
  endclass
  function void C::add(C w);
    foreach (w.m_p[q]) q.m_p[this] = 1;
  endfunction
endpackage
package b;
  import up::*;
endpackage
module top;
  import b::*;
endmodule
