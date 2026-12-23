// § hierCallArgProviderDef788
// pair of b02: the formal in the SECOND position: `str.substr(e - 1, s)`
package up;
  function automatic string h(string str, int s, int e);
    return str.substr(e - 1, s);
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
