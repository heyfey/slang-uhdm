// § hierCallArgProviderDef788
// pair of b03: the argument is a body LOCAL
package up;
  function automatic int h(string str, int s, int e);
    int l;
    l = s;
    return str.getc(l);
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
