// § dottedPropOwnTsCopy790
// pair of c01: the property read by its bare name (golden keeps the home's answer)
package up;
  class C;
    typedef bit edges_t[C];
    edges_t m_p;
    extern function void add(C w);
  endclass
  function void C::add(C w);
    int n;
    foreach (m_p[q]) n++;
  endfunction
endpackage
package b;
  import up::*;
endpackage
import b::*;
module top;
endmodule
