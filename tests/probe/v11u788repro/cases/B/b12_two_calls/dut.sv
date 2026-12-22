// § hierCallArgProviderDef788
// two calls on one base: `str.getc(s) + str.getc(e)`
package up;
  function automatic int h(string str, int s, int e);
    return str.getc(s) + str.getc(e);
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
