// § hierCallArgProviderDef788
// pair of b03: the argument is an operation over the formal: `str.getc(s + 1)`
package up;
  function automatic int h(string str, int s, int e);
    return str.getc(s + 1);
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
