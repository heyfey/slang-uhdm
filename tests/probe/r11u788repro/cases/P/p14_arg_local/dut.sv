// § hierCallArgProviderDef788
// a local as the argument: golden binds it to the base's formal too, a's in b
package up;
  function automatic string h(string str);
    int k;
    k = 1;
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
