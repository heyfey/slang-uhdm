// dottedPropOwnTsCopy790, residue (CMP_FAIL on other causes, base and verified alike):
// a typedef of the class's typedef: golden binds the shared home object to set2_t 4:13 under
// the class with an alias; ours set2_t 5:13 without; the law does not fire
package hp;
  class Node;
    typedef bit set_t[Node];
    typedef set_t set2_t;
    set2_t peers;
    extern function int walk(Node w);
  endclass
  function int Node::walk(Node w);
    int n;
    foreach (w.peers[k]) n++;
    return n;
  endfunction
endpackage
package mid;
  import hp::*;
endpackage
import mid::*;
module top;
endmodule
