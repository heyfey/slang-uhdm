// § hierCallArgProviderDef788
// pair of b02: the method is getc with one argument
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
module top;
  import b::*;
endmodule
