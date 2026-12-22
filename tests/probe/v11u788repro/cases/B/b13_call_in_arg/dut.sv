// § hierCallArgProviderDef788
// a call inside the argument: `str.getc(t.len())`
package up;
  function automatic int h(string str, string t);
    return str.getc(t.len());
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
