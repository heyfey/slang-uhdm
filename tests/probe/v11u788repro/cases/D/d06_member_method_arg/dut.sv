// § hierCallArgProviderDef788
// the method call on a LATER member: `k.nm.substr(s, 1)`
package up;
  class K;
    string nm;
  endclass
  function automatic string h(K k, int s);
    return k.nm.substr(s, 1);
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
