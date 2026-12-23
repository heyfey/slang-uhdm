// § dottedPropOwnTsCopy790
// a foreach over a formal's property of the class's array typedef, in an
// out-of-body method; the home package reached from $unit through b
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
import b::*;
module top;
endmodule
