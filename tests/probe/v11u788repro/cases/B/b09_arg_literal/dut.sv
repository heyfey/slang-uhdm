// § hierCallArgProviderDef788
// pair of b03: the argument is a literal
package up;
  function automatic int h(string str, int s, int e);
    return str.getc(1);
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
