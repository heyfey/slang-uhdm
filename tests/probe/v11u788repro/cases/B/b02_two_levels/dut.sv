// § hierCallArgProviderDef788
// two import levels (b reaches up through a): `str.substr(s, e - 1)`
package up;
  function automatic string h(string str, int s, int e);
    return str.substr(s, e - 1);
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
