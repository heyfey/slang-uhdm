// § dottedHandleSubrVar790v
// pair of h01 (tools/probe/v11u790repro/cases/H/h01_pkg_var_handle): the same package
// variable g exists, the loop reads the formal w: golden takes the property's own copy
package hp;
  class Node;
    typedef bit set_t[Node];
    set_t peers;
    extern function int walk(Node w);
  endclass
  Node g;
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
