// § hierCallArgProviderDef788
// a user class method on a handle formal: `k.m(s)`
package up;
  class K;
    function int m(int x);
      return x + 1;
    endfunction
  endclass
  function automatic int h(K k, int s);
    return k.m(s);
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
