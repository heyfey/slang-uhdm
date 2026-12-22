// § hierCallArgProviderDef788
// both arguments of the call, written twice the same, bind a's `str` in b's copy
package up;
  function automatic string h(string str, int k);
    return str.substr(k, k);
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
