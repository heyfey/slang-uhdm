// § dottedPropOwnTsCopy790
// the property read through a local class handle
package up;
  class C;
    typedef bit edges_t[C];
    edges_t m_p;
    extern function void add(C w);
  endclass
  function void C::add(C w);
    C x;
    x = w;
    foreach (x.m_p[q]) q.m_p[this] = 1;
  endfunction
endpackage
package b;
  import up::*;
endpackage
import b::*;
module top;
endmodule
