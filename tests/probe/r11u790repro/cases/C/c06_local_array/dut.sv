// § dottedPropOwnTsCopy790
// control: a local of the typedef read by its bare name keeps the home's answer
package up;
  class C;
    typedef bit edges_t[C];
    edges_t m_p;
    extern function void add(C w);
  endclass
  function void C::add(C w);
    edges_t loc;
    loc = w.m_p;
    foreach (loc[q]) q.m_p[this] = 1;
  endfunction
endpackage
package b;
  import up::*;
endpackage
import b::*;
module top;
endmodule
