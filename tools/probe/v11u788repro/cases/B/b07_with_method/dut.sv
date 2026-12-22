// § hierCallArgProviderDef788
// an array method with `with` reading a formal: `q.find(x) with (x == s)`
package up;
  function automatic int h(int q[$], int s);
    int r[$];
    r = q.find(x) with (x == s);
    return r.size();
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
