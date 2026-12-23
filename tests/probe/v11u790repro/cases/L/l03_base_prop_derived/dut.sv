// § dottedPropOwnTsCopy790
// a base class's property read through a derived class's formal handle
package hp;
  class Node;
    typedef bit set_t[Node];
    set_t peers;
  endclass
  class Leaf extends Node;
    extern function int walk(Leaf w);
  endclass
  function int Leaf::walk(Leaf w);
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
