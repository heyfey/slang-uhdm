// dottedHandleSubrVar790v, residue (CMP_FAIL on other causes, base and verified alike):
// pair of h02 by the path's length: w.nxt.peers, three elements: golden binds the home
// loop variable to the SECOND element's class_typespec (under class_var nxt); the law
// abstains (the base's class typedef object)
package hp;
  class Node;
    typedef bit set_t[Node];
    set_t peers;
    Node nxt;
    extern function int walk(Node w);
  endclass
  function int Node::walk(Node w);
    int n;
    foreach (w.nxt.peers[k]) n++;
    return n;
  endfunction
endpackage
package mid;
  import hp::*;
endpackage
import mid::*;
module top;
endmodule
