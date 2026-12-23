// § hierCallArgProviderDef788
// compare with a string formal as argument: `str.compare(t)`
package up;
  function automatic int h(string str, string t);
    return str.compare(t);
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
