// § hierBaseKeepsOwnFormal788
// a LOCAL queue as the base with a formal as the argument: `q.delete(i)`, `q[i]`
package up;
  function automatic int h(int i);
    int q[$];
    q.push_back(i);
    q.delete(i);
    return q.size();
  endfunction
endpackage
package a;
  import up::*;
endpackage
package b;
  import a::*;
endpackage
module top;
  import b::*;
endmodule
