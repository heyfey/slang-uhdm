// § dottedPropOwnTsCopy790
// pair of c01: the property's type written without the typedef (no copy, no alias)
package up;
  class C;
    bit m_p[C];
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
