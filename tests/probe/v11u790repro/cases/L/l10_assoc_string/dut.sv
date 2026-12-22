// § dottedPropOwnTsCopy790
// the class's typedef: an associative array over string
package hp;
  class Node;
    typedef int cnt_t[string];
    cnt_t peers;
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
