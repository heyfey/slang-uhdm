// § hierCallArgProviderDef788
// the same formal as both arguments: `str.substr(s, s)`
package up;
  function automatic string h(string str, int s, int e);
    return str.substr(s, s);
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
