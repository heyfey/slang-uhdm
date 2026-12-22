// dottedHandleSubrVar790v, residue (CMP_FAIL on other causes, base and verified alike):
// the handle is a PACKAGE variable g: golden binds the home loop variable to the unparented
// int fallback; the law abstains (the base's class typedef object, as before the pass)
package hp;
  class Node;
    typedef bit set_t[Node];
    set_t peers;
    extern function int walk(Node w);
  endclass
  Node g;
  function int Node::walk(Node w);
    int n;
    foreach (g.peers[k]) n++;
    return n;
  endfunction
endpackage
package mid;
  import hp::*;
endpackage
import mid::*;
module top;
endmodule
