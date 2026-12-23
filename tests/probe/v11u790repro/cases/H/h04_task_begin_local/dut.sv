// § dottedHandleSubrVar790v
// the handle is a local of a begin block inside an out-of-body task: golden takes the
// property's own copy (a subroutine variable in any begin scope of it)
package hp;
  class Node;
    typedef int q_t[$];
    q_t peers;
    extern task walk(Node w, output int n);
  endclass
  task Node::walk(Node w, output int n);
    n = 0;
    begin
      Node y;
      y = w;
      foreach (y.peers[k]) n += k;
    end
  endtask
endpackage
package mid;
  import hp::*;
endpackage
import mid::*;
module top;
endmodule
