// § hierCallArgProviderDef788
// pair of b03: the base is a body LOCAL
package up;
  function automatic int h(string str, int s, int e);
    string l;
    l = str;
    return l.getc(s);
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
