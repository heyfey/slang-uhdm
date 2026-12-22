// § hierBaseKeepsOwnFormal788
// a foreach over a member of a class-handle formal: `foreach (from.m_kids[i])` (pass 774's landing cell, reduced)
package up;
  class node;
    int m_kids[$];
  endclass
  function automatic int kids(node from);
    int n = 0;
    foreach (from.m_kids[i]) n++;
    return n;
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
