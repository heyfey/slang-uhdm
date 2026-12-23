// § hierCallArgProviderDef788
// boundary: the base is a package variable; the argument binds the copy's own formal
package up;
  class K;
    function void set(string s);
    endfunction
  endclass
  K o;
  function automatic void h(string id);
    o.set(id);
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
