// § hierCallArgProviderDef788
// the argument IS the base's formal: `str.compare(str)`
package up;
  function automatic int h(string str, string t);
    return str.compare(str);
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
