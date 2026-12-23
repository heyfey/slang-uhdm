// § dottedPropOwnTsCopy790
// a dotted int queue property of the class's typedef: the scalar index's home alike
package up;
  class C;
    typedef int iq_t[$];
    iq_t m_p;
    extern function void add(C w);
  endclass
  function void C::add(C w);
    foreach (w.m_p[q]) w.m_p[q] = 1;
  endfunction
endpackage
package b;
  import up::*;
endpackage
import b::*;
module top;
endmodule
