// dottedPropOwnTsCopy790, residue (CMP_FAIL on other causes, base and verified alike):
// two loop variables over a dotted property of a two-dimensional class typedef: golden binds
// the shared home objects to the property's own copy; ours an unnamed array typespec
package hp;
  class Node;
    typedef byte cnt_t[2][string];
    cnt_t peers;
    extern function int walk(Node w);
  endclass
  function int Node::walk(Node w);
    int n;
    foreach (w.peers[i, s]) n += i;
    return n;
  endfunction
endpackage
package mid;
  import hp::*;
endpackage
import mid::*;
module top;
endmodule
