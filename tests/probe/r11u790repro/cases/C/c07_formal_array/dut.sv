// § dottedPropOwnTsCopy790
// control: a formal of the typedef keeps the home's answer
package up;
  class C;
    typedef bit edges_t[C];
    edges_t m_p;
    extern function void add(edges_t e);
  endclass
  function void C::add(edges_t e);
    foreach (e[q]) q.m_p[this] = 1;
  endfunction
endpackage
package b;
  import up::*;
endpackage
import b::*;
module top;
endmodule
