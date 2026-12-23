// § hierCallArgProviderDef788
// pair of b03: the argument is a PACKAGE variable
package up;
  int pv;
  function automatic int h(string str, int s, int e);
    return str.getc(pv);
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
