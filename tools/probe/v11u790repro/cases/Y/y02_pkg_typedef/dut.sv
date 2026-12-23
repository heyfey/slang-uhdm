// dottedPropOwnTsCopy790, residue (CMP_FAIL on other causes, base and verified alike):
// the property is declared with a PACKAGE typedef: golden binds the shared home object to the
// property's own copy of the package typedef (alias set); ours a class_typespec; the law reads
// only a class's typedef and does not fire (narrower than golden)
package hp;
  typedef class Node;
  typedef bit set_t[Node];
  class Node;
    set_t peers;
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
