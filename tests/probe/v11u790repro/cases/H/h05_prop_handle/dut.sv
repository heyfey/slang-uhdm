// § dottedHandleSubrVar790v
// the handle is a class property (nxt.peers, two elements): golden binds the int
// fallback; the law abstains (equal on the base)
package hp;
  class Node;
    typedef bit set_t[Node];
    set_t peers;
    Node nxt;
    extern function int walk(Node w);
  endclass
  function int Node::walk(Node w);
    int n;
    foreach (nxt.peers[k]) n++;
    return n;
  endfunction
endpackage
package mid;
  import hp::*;
endpackage
import mid::*;
module top;
endmodule
