// § dottedPropOwnTsCopy790
// a package function taking the class handle
package hp;
  class Node;
    typedef bit set_t[Node];
    set_t peers;
  endclass
  function automatic int walk(Node w);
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
