// § dottedPropOwnTsCopy790
// two properties of the same typedef, the loop over the second: its own copy
package hp;
  class Node;
    typedef bit set_t[Node];
    set_t preds;
    set_t succs;
    extern function int walk(Node w);
  endclass
  function int Node::walk(Node w);
    int n;
    foreach (w.succs[k]) n++;
    return n;
  endfunction
endpackage
package mid;
  import hp::*;
endpackage
import mid::*;
module top;
endmodule
