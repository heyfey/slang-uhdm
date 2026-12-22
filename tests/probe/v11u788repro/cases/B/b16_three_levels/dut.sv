// § hierCallArgProviderDef788
// three import levels: `str.getc(s)`
package up;
  function automatic int h(string str, int s, int e);
    return str.getc(s);
  endfunction
endpackage
package a;
  import up::*;
endpackage
package b;
  import a::*;
endpackage
package c;
  import b::*;
endpackage
module top;
  import c::*;
endmodule
