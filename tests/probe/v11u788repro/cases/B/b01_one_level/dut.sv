// § hierCallArgProviderDef788
// one import level (a imports up; no provider): `str.substr(s, e - 1)`
package up;
  function automatic string h(string str, int s, int e);
    return str.substr(s, e - 1);
  endfunction
endpackage
package a;
  import up::*;
endpackage
module top;
  import a::*;
endmodule
