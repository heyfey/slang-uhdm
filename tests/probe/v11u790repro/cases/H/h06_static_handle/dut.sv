// § dottedHandleSubrVar790v
// the handle is a static class property (root.peers): golden binds the int fallback;
// the law abstains (equal on the base)
package hp;
  class Node;
    typedef bit set_t[Node];
    set_t peers;
    static Node root;
    extern function int walk();
  endclass
  function int Node::walk();
    int n;
    foreach (root.peers[k]) n++;
    return n;
  endfunction
endpackage
package mid;
  import hp::*;
endpackage
import mid::*;
module top;
endmodule
