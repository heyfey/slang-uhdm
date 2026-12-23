// § hierCallArgProviderDef788
// pair of b03: the base is a PACKAGE variable
package up;
  string pstr;
  function automatic int h(string str, int s, int e);
    return pstr.getc(s);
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
