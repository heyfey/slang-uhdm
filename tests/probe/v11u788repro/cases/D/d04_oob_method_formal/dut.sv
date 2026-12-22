// § hierBaseKeepsOwnFormal788
// an out-of-body method with a class-handle formal read through a member and a method argument
package up;
  class node;
    int m_kids[$];
    string m_name;
    extern function int walk(node from, string path);
  endclass
  function int node::walk(node from, string path);
    int n = 0;
    for (int i = 0; i < path.len(); i++)
      if (path.substr(i, i) == "/") n += from.m_kids.size();
    return n + from.m_name.len();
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
