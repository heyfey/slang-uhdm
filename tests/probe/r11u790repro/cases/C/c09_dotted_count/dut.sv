// § dottedPropOwnTsCopy790
// pair of c02: the formal's property, the body not reading the loop variable
package up;
  class C;
    typedef bit edges_t[C];
    edges_t m_p;
    extern function void add(C w);
  endclass
  function void C::add(C w);
    int n;
    foreach (w.m_p[q]) n++;
  endfunction
endpackage
package b;
  import up::*;
endpackage
import b::*;
module top;
endmodule
